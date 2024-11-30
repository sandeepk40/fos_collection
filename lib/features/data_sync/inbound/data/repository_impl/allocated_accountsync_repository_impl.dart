import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/services.dart";
import "../../../../../core/utils/worker.dart";
import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/account_details/data/datasource/remote/payment_history_api.dart";
import "../../../../accounts/account_details/data/model/payment_history_response_model.dart";
import "../../domain/entities/account_last_sync_details_entity.dart";
import "../../domain/entities/allocated_account_offline_entity.dart";
import "../../domain/repository/allocated_accountsync_repository.dart";
import "../datasource/account_last_sync_api.dart";
import "../datasource/allocated_accountsync_api.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "../models/account_last_sync_response_model.dart";
import "../models/allocated_account_offline_resp.dart";
import "allocated_account_offline_entity_mapper.dart";

class AllocatedAccountSyncRepositoryImpl
    implements AllocatedAccountSyncRepository {
  final AllocatedAccountSyncApi _accountSyncApi;
  final PaymentHistoryApi _paymentHistoryApi;
  final AllocatedAccountSyncDBSource _accountSyncDb;
  final AccountLastSyncApi _accountLastSyncApi;
  late Worker worker;

  AllocatedAccountSyncRepositoryImpl({
    AllocatedAccountSyncApi? accountSyncApi,
    PaymentHistoryApi? paymentHistoryApi,
    AllocatedAccountSyncDBSource? accountSyncDb,
    AccountLastSyncApi? accountLastSyncApi,
  })  : _accountSyncApi = accountSyncApi ??
            AllocatedAccountSyncApi(CollectionNetworkClient().dio),
        _paymentHistoryApi = paymentHistoryApi ??
            PaymentHistoryApi(CollectionNetworkClient().dio),
        _accountSyncDb = accountSyncDb ??
            AllocatedAccountSyncDBSourceImpl(
                buildNumber: databaseSchemaVersion),
        _accountLastSyncApi = accountLastSyncApi ??
            AccountLastSyncApi(CollectionNetworkClient().dio) {
    init();
    _accountSyncDb.setLogs(logs: (message) {
      FirebaseCrashlytics.instance.log(message);
    });
  }

  Future<void> init() async {
    worker = await Worker.spawn();
  }

  @override
  Future<Result<AllocatedAccountOfflineDataEntity>>
      fetchAllocatedAccountsForOffline(
          {DateTime? lastSyncDate,
          required int pageNumber,
          required int pageSize,
          required String userIds,
          required DateTime lastServerSyncDateTime}) async {
    try {
      String? dateString = lastSyncDate != null
          ? DateFormat(DateTimeHelper.dateFormatDdMMyyyy).format(lastSyncDate)
          : null;
      // AllocatedAccountOfflineResp response =
      //     await _accountSyncApi.fetchAllocatedAccountsForOffline(
      //         lastSyncDate: dateString,
      //         pageNumber: pageNumber,
      //         pageSize: pageSize,
      //         isOffline: true,
      //         userIds: userIds);
      RootIsolateToken token = RootIsolateToken.instance!;
      final response = await worker.makeApiCall({
        "token": token,
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "userIds": userIds,
        "lastSyncDate": dateString,
      });
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          // Save into database
          final accountsForDb =
              AllocatedAccountOfflineEntityMapper.mapToDbModel(
                  models: response.offlineData?.allocatedAccounts ?? [],
                  lastServerSyncDateTime: lastServerSyncDateTime);
          final result =
              await _accountSyncDb.storeAllocatedAccountsNew(accountsForDb);
          if (!result["hasData"]) {
            FirebaseCrashlytics.instance.log(
                "Allocated Accounts Offline Failed while Saving into Local DB ${UserSessionInfo().userInfoEntity.name}: ${CommonUtils.getEmpCodeLastFourCharacters()} ${result["error"]}");
            return Result.apiFailure("Storage Failure");
          }
          return Result.success(AllocatedAccountOfflineDataEntity(
              allocatedAccountsCounts:
                  response.offlineData?.allocatedAccounts?.length ?? 0,
              totalCount: response.offlineData?.totalCount));
        case APIStatus.failure:
          FirebaseCrashlytics.instance.recordError(
              Exception(
                  "Allocated Accounts Offline Failed for ${UserSessionInfo().userInfoEntity.name}: ${CommonUtils.getEmpCodeLastFourCharacters()}"),
              null,
              fatal: true);
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      FirebaseCrashlytics.instance.log(
          "Allocated Accounts Offline Failed Repo Catch Bloc ${UserSessionInfo().userInfoEntity.name}: ${CommonUtils.getEmpCodeLastFourCharacters()} ${e.toString()}");
      return Result.apiFailure(e);
    }
  }

  @override
  Future<bool> clearOutDatedAccountsFromDB(DateTime lastSyncDate) {
    return _accountSyncDb.clearAllocatedAccountsOldThan(lastSyncDate);
  }

  @override
  Future<Result<void>> fetchPaymentHistory(
      List<String> hpaNumbers, String branchCode) async {
    try {
      PaymentHistoryResponseModel response =
          await _paymentHistoryApi.fetchPaymentHistory(
              hpaNumber: hpaNumbers.join(","), agentBranchCode: branchCode);

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          // Save into database
          final listPaymentHistoryDataDB = AllocatedAccountOfflineEntityMapper
              .mapToPaymentHistoryDataDbModel(response.paymentHistoryData);

          for (var paymentHistoryData in listPaymentHistoryDataDB) {
            final result =
                await _accountSyncDb.updatePaymentHistory(paymentHistoryData);
            if (!result) {
              return Result.apiFailure("Storage Failure");
            }
          }
          return Result.success(null);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<AccountLastSyncDetailsEntity>> fetchAccountLastSync() async {
    try {
      AccountLastSyncResponseModel response =
          await _accountLastSyncApi.fetchAccountLastSyncDetails();

      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(AccountLastSyncDetailsEntity(
              lastSyncTime: response.data?.lastSyncTime ?? ""));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
