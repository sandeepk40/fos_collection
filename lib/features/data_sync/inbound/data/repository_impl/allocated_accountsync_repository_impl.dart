import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/allocated_account_offline_entity.dart";
import "../../domain/repository/allocated_accountsync_repository.dart";
import "../datasource/allocated_accountsync_api.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "../models/allocated_account_offline_resp.dart";
import "allocated_account_offline_entity_mapper.dart";

class AllocatedAccountSyncRepositoryImpl
    implements AllocatedAccountSyncRepository {
  late final AllocatedAccountSyncApi _accountSyncApi;
  late final AllocatedAccountSyncDBSource _accountSyncDb;

  AllocatedAccountSyncRepositoryImpl(
      [AllocatedAccountSyncApi? accountSyncApi,
      AllocatedAccountSyncDBSource? accountSyncDb]) {
    // Dio dio = Dio(
    //   BaseOptions(
    //     baseUrl: "https://api-dev.mmfsl.com/",
    //     responseType: ResponseType.json,
    //   ),
    // );
    _accountSyncApi = accountSyncApi ??
        AllocatedAccountSyncApi(CollectionNetworkClient().dio);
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
      AllocatedAccountOfflineResp response = await _accountSyncApi
          .fetchAllocatedAccountsForOffline(dateString, pageNumber, pageSize);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          List<AllocatedAccountOfflineEntity?>? accounts =
              AllocatedAccountOfflineEntityMapper.mapToEntity(
                  response.offlineData?.allocatedAccounts ?? []);

          // Save into database
          final accountsForDb =
              AllocatedAccountOfflineEntityMapper.mapToDbModel(accounts);
          final result = _accountSyncDb.storeAllocatedAccounts(accountsForDb);
          if (!result) {
            return Result.apiFailure("Storage Failure");
          }
          return Result.success(AllocatedAccountOfflineDataEntity(
              accounts, response.offlineData?.totalCount));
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
  bool clearOutDatedAccountsFromDB(DateTime lastSyncDate) {
    return _accountSyncDb.clearAllocatedAccountsOldThan(lastSyncDate);
  }
}
