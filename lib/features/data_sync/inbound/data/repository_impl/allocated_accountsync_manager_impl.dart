import "package:network/repository/models/result.dart";
import "package:storage/storage_manager.dart";

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/utils/date_time_helper.dart';
import '../../domain/entities/allocated_account_offline_entity.dart';
import '../../domain/repository/allocated_accountsync_manager.dart';
import '../../domain/repository/allocated_accountsync_repository.dart';

class AllocatedAccountSyncManagerImpl implements AllocatedAccountSyncManager {
  late AllocatedAccountSyncRepository accountSyncRepository;
  late Storage storage;

  AllocatedAccountSyncManagerImpl(
      {required this.accountSyncRepository, required this.storage});

  bool isStartAccountSync = false;
  int pageSize = 50;
  int? totalCount;

  int currentPageNumber = 1;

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
    await _startedAccountSync();
    isStartAccountSync = false;
  }

  Future<void> _startedAccountSync() async {
    DateTime? lastSyncDate =
        await storage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);

    DateTime currentDate = DateTime.now();
    if (lastSyncDate != null &&
        DateTimeHelper.isSameDay(lastSyncDate, currentDate)) {
      isStartAccountSync = false;
      return;
    }

    DateTime? inProgressAllocAccSyncDate =
        await storage.getItem(key: LocalStorageKey.inProgressAllocAccSyncDate);

    if (inProgressAllocAccSyncDate != null &&
        DateTimeHelper.isSameDay(inProgressAllocAccSyncDate, currentDate)) {
      int? currentPageNumberLastTimeStopSaved = await storage.getItem(
          key: LocalStorageKey.inProgressAllocAccCurrentPageNumber);
      if (currentPageNumberLastTimeStopSaved != null &&
          currentPageNumberLastTimeStopSaved > currentPageNumber) {
        currentPageNumber = currentPageNumberLastTimeStopSaved;
      }
    }

    final Result<dynamic> result = await accountSyncRepository
        .fetchAllocatedAccountsForOffline(null, currentPageNumber, pageSize);
    if (result is Success<AllocatedAccountOfflineDataEntity>) {
      var allocatedAccountsCounts = result.data.allocatedAccountsCounts;

      // Server records got null
      totalCount ??= result.data.totalCount;

      if (allocatedAccountsCounts == 0 || totalCount == null) {
        await _finishedAccountSync(currentDate);
        return;
      }

      currentPageNumber += pageSize;
      await _updateInProgressCurrentSync(currentDate);
      // Current Page Number to fetch from api got accessed from total record on server.
      // Terminal condition: end of synchronization
      if (currentPageNumber >= totalCount!) {
        await _finishedAccountSync(currentDate);
        return;
      }
      // initiate next pagination api invoke
      await _startedAccountSync();
    } else if (result is Fail) {
      // if (result.errorMessage == "Storage Failure") {}
      await _stoppedAccountSync(currentDate);
    }
  }

  Future<void> _updateInProgressCurrentSync(DateTime currentDate) async {
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: currentDate);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: currentPageNumber);
  }

  Future<void> _stoppedAccountSync(DateTime currentDate) async {
    isStartAccountSync = false;
  }

  Future<void> _finishedAccountSync(DateTime currentDate) async {
    currentPageNumber = 0;
    // Save lastSyncDate to currentDate
    _clearOutDatedAccountsFromDB(currentDate);
    await storage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate, value: currentDate);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: null);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: null);
    isStartAccountSync = false;
  }

  void _clearOutDatedAccountsFromDB(DateTime currentDate) {
    // Clear the database
    accountSyncRepository
        .clearOutDatedAccountsFromDB(DateTimeHelper.dayOfDate(currentDate));
  }
}
