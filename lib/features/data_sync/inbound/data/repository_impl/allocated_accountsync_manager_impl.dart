import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:fos_collection/core/utils/worker.dart";
import "package:network/repository/models/result.dart";
import "package:storage/storage_manager.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../domain/entities/account_last_sync_details_entity.dart";
import "../../domain/entities/allocated_account_offline_entity.dart";
import "../../domain/repository/allocated_accountsync_manager.dart";
import "../../domain/repository/allocated_accountsync_repository.dart";
import "allocated_accountsync_repository_impl.dart";

class AllocatedAccountSyncManagerImpl implements AllocatedAccountSyncManager {
  late AllocatedAccountSyncRepository accountSyncRepository;
  late UserInfoRepository userInfoRepository;
  late Storage storage;
  late AllocatedAccountSyncDBSource allocatedAccountSyncDBSource;

  AllocatedAccountSyncManagerImpl._privateConstructor(
      {required this.accountSyncRepository,
      required this.userInfoRepository,
      required this.allocatedAccountSyncDBSource,
      required this.storage});

  static final AllocatedAccountSyncManagerImpl _singletonInstance =
      AllocatedAccountSyncManagerImpl._privateConstructor(
    accountSyncRepository: AllocatedAccountSyncRepositoryImpl(),
    userInfoRepository: UserInfoRepositoryImpl(),
    storage: Storage.localManager,
    allocatedAccountSyncDBSource:
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion),
  );

  factory AllocatedAccountSyncManagerImpl() => _singletonInstance;

  // Set mock objects to create instance
  @visibleForTesting
  static AllocatedAccountSyncManagerImpl setMockInstanceForTestCase({
    required AllocatedAccountSyncRepository accountSyncRepository,
    required UserInfoRepository userInfoRepository,
    required Storage storage,
    required AllocatedAccountSyncDBSource allocatedAccountSyncDBSource,
  }) {
    return AllocatedAccountSyncManagerImpl._privateConstructor(
        userInfoRepository: userInfoRepository,
        accountSyncRepository: accountSyncRepository,
        allocatedAccountSyncDBSource: allocatedAccountSyncDBSource,
        storage: storage);
  }

  bool isStartAccountSync = false;
  int pageSize = 50;
  int? totalCount;

  int currentPageNumber = 1;

  final int numberOfGetPaymentHistory = 3;
  final int apiCallInSingleRequest = 5;
  late bool oneMoreTryForFailureHPA = true;
  late UserInfoEntity userInfoEntity;

  @override
  Future<void> startAccountSync() async {
    // NOTE: Remove it
    /*
    await storage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate, value: null);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: null);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: null);
    */
    //Synchronization is in progress
    if (isStartAccountSync) {
      return;
    }
    isStartAccountSync = true;
    userInfoEntity = await userInfoRepository.getUserInfo();
    final Result<dynamic> response =
        await accountSyncRepository.fetchAccountLastSync();
    if (response is Success<AccountLastSyncDetailsEntity>) {
      DateTime? lastServerSyncDateTime =
          DateTimeHelper.lastServerSyncDate(response.data.lastSyncTime);
      if (lastServerSyncDateTime != null) {
        await _startedAccountSync(lastServerSyncDateTime);
      } else {
        fetchHPANumbersAndUserInfo();
      }
    }
  }

  Future<void> _startedAccountSync(DateTime lastSyncServerDateTime) async {
    DateTime? lastSyncDate =
        await storage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);

    if (lastSyncDate != null &&
        DateTimeHelper.isGreaterOrEqualToDateTime(
            lastSyncDate, lastSyncServerDateTime)) {
      // fetch payment history parallel without waiting
      fetchHPANumbersAndUserInfo();
      return;
    }

    DateTime? inProgressAllocAccSyncDate =
        await storage.getItem(key: LocalStorageKey.inProgressAllocAccSyncDate);

    if (inProgressAllocAccSyncDate != null &&
        DateTimeHelper.isGreaterOrEqualToDateTime(
            inProgressAllocAccSyncDate, lastSyncServerDateTime)) {
      int? currentPageNumberLastTimeStopSaved = await storage.getItem(
          key: LocalStorageKey.inProgressAllocAccCurrentPageNumber);
      if (currentPageNumberLastTimeStopSaved != null &&
          currentPageNumberLastTimeStopSaved > currentPageNumber) {
        currentPageNumber = currentPageNumberLastTimeStopSaved;
      }
    }

    String userIds = userInfoEntity.empCode ?? "";
    // ABM/ACM User
    if (userIds.isNotEmpty &&
        userInfoEntity.isSupervisor() &&
        (userInfoEntity.reporteesList?.isNotEmpty ?? false)) {
      userIds += ",";
      userIds +=
          userInfoEntity.reporteesList?.map((e) => e.sapCode).join(",") ?? "";
    }

    final Result<dynamic> result =
        await accountSyncRepository.fetchAllocatedAccountsForOffline(
            pageNumber: currentPageNumber,
            pageSize: pageSize,
            userIds: userIds,
            lastServerSyncDateTime: lastSyncServerDateTime);

    if (result is Success<AllocatedAccountOfflineDataEntity>) {
      var allocatedAccountsCounts = result.data.allocatedAccountsCounts;

      // Server records got null
      totalCount ??= result.data.totalCount;

      if (allocatedAccountsCounts == 0 || totalCount == null) {
        await _finishedAccountSync(lastSyncServerDateTime);
        return;
      }

      currentPageNumber += 1;
      await _updateInProgressCurrentSync(lastSyncServerDateTime);
      // Current Page Number to fetch from api got accessed from total record on server.
      // Terminal condition: end of synchronization
      if ((currentPageNumber - 1) * pageSize >= totalCount!) {
        await _finishedAccountSync(lastSyncServerDateTime);
        return;
      }
      // initiate next pagination api invoke
      await _startedAccountSync(lastSyncServerDateTime);
    } else if (result is Fail) {
      // if (result.errorMessage == "Storage Failure") {}
      await _stoppedAccountSync(lastSyncServerDateTime);
      return;
    }
  }

  Future<void> _updateInProgressCurrentSync(
      DateTime lastSyncServerDateTime) async {
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate,
        value: lastSyncServerDateTime);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: currentPageNumber);
  }

  Future<void> _stoppedAccountSync(DateTime lastSyncServerDateTime) async {
    // fetch payment history parallel without waiting
    fetchHPANumbersAndUserInfo();
  }

  Future<void> _finishedAccountSync(DateTime lastSyncServerDateTime) async {
    currentPageNumber = 0;
    // Save lastSyncDate to lastSyncServerDateTime
    await _clearOutDatedAccountsFromDB(lastSyncServerDateTime);
    await storage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate,
        value: lastSyncServerDateTime);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: null);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: null);
    // fetch payment history parallel without waiting
    fetchHPANumbersAndUserInfo();
  }

  Future<void> _clearOutDatedAccountsFromDB(
      DateTime lastSyncServerDateTime) async {
    // Clear the database
    await accountSyncRepository
        .clearOutDatedAccountsFromDB(lastSyncServerDateTime);
  }

  Future<void> fetchHPANumbersAndUserInfo() async {
    final hpaNumbers =
        allocatedAccountSyncDBSource.getHPANumbersWithNoPaymentHistory();
    if (hpaNumbers.isNotEmpty) {
      //TODO:- if branch code is not available fetching from user's API
      if (userInfoEntity.branchCode == null ||
          userInfoEntity.branchCode?.isEmpty == true) {
        FirebaseCrashlytics.instance.recordError(
            Exception(
                "Allocated Accounts Offline Sync Payment history Branch code empty ${UserSessionInfo().userInfoEntity.name}: ${CommonUtils.getEmpCodeLastFourCharacters()}"),
            null,
            fatal: true);
        final Result<UserInfoEntity> result =
            await userInfoRepository.fetchUserInfoData();
        if (result is Success<UserInfoEntity>) {
          UserSessionInfo().userInfoEntity = result.data;
          userInfoEntity = UserSessionInfo().userInfoEntity;
        }
      }
      await fetchPaymentHistory(hpaNumbers, userInfoEntity.branchCode ?? "");
    }
    isStartAccountSync = false;
  }

  Future<void> fetchPaymentHistory(
      List<String> hpaNumbers, String branchCode) async {
    if (hpaNumbers.isEmpty) {
      if (oneMoreTryForFailureHPA) {
        oneMoreTryForFailureHPA = false;
        final hpaNumbers =
            allocatedAccountSyncDBSource.getHPANumbersWithNoPaymentHistory();
        await fetchPaymentHistory(hpaNumbers, branchCode);
      }
      return; // Base case: no more records to process
    }
    // // Take the next batch of records
    List<String> totalBatchInSingleCall = hpaNumbers
        .take(numberOfGetPaymentHistory * apiCallInSingleRequest)
        .toList();

    // Simulate an API call for the current batch
    List<Future<Result<void>>> paymentHistoryRes = [];
    for (var i = 0;
        i < (totalBatchInSingleCall.length / numberOfGetPaymentHistory).ceil();
        i++) {
      final startIndex = i * numberOfGetPaymentHistory;
      var endIndex = startIndex + numberOfGetPaymentHistory;
      if (endIndex > hpaNumbers.length) {
        endIndex = hpaNumbers.length;
      }
      List<String> batch = hpaNumbers.getRange(startIndex, endIndex).toList();
      paymentHistoryRes
          .add(accountSyncRepository.fetchPaymentHistory(batch, branchCode));
    }
    await Future.wait([...paymentHistoryRes]);

    // Remove the processed records from the original list
    final updatedHPANumbers = hpaNumbers
        .skip(numberOfGetPaymentHistory * apiCallInSingleRequest)
        .toList();

    // Recursive call for the remaining records
    await fetchPaymentHistory(updatedHPANumbers, branchCode);
  }
}
