import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/account_details/data/datasource/remote/payment_history_api.dart";
import "../../../../accounts/account_details/data/model/payment_history_response_model.dart";
import "../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import "../../domain/entities/allocated_account_offline_entity.dart";
import "../../domain/repository/allocated_accountsync_repository.dart";
import "../datasource/allocated_accountsync_api.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "../models/allocated_account_offline_resp.dart";
import "allocated_account_offline_entity_mapper.dart";

class AllocatedAccountSyncRepositoryImpl
    implements AllocatedAccountSyncRepository {
  late final AllocatedAccountSyncApi _accountSyncApi;
  late final PaymentHistoryApi _paymentHistoryApi;
  late final AllocatedAccountSyncDBSource _accountSyncDb;

  AllocatedAccountSyncRepositoryImpl(
      [AllocatedAccountSyncApi? accountSyncApi,
      PaymentHistoryApi? paymentHistoryApi,
      AllocatedAccountSyncDBSource? accountSyncDb]) {
    // Dio dio = Dio(
    //   BaseOptions(
    //     baseUrl: "https://api-dev.mmfsl.com/",
    //     responseType: ResponseType.json,
    //   ),
    // );
    _accountSyncApi = accountSyncApi ??
        AllocatedAccountSyncApi(CollectionNetworkClient().dio);
    _paymentHistoryApi =
        paymentHistoryApi ?? PaymentHistoryApi(CollectionNetworkClient().dio);
    _accountSyncDb = accountSyncDb ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<AllocatedAccountOfflineDataEntity>>
      fetchAllocatedAccountsForOffline(
          DateTime? lastSyncDate, int pageNumber, int pageSize) async {
    try {
      String? dateString = lastSyncDate != null
          ? DateFormat("dd/MM/yyyy").format(lastSyncDate)
          : null;
      AllocatedAccountOfflineResp response =
          await _accountSyncApi.fetchAllocatedAccountsForOffline(
              lastSyncDate: dateString,
              pageNumber: pageNumber,
              pageSize: pageSize,
              isOffline: true);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          // Save into database
          final accountsForDb =
              AllocatedAccountOfflineEntityMapper.mapToDbModel(
                  response.offlineData?.allocatedAccounts ?? []);
          final result =
              await _accountSyncDb.storeAllocatedAccounts(accountsForDb);
          if (!result) {
            return Result.apiFailure("Storage Failure");
          }
          return Result.success(AllocatedAccountOfflineDataEntity(
              allocatedAccountsCounts:
                  response.offlineData?.allocatedAccounts?.length ?? 0,
              totalCount: response.offlineData?.totalCount));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } on Exception catch (e) {
      return Result.apiFailure(e);
    } catch (e) {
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
              hpaNumber: hpaNumbers.join(","),
              agentBranchCode: branchCode ?? "");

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
    } on Exception catch (e) {
      return Result.apiFailure(e);
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
