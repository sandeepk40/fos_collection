import 'package:dio/dio.dart';
import 'package:fos_collection/features/accountsync/data/datasource/accountsync_api.dart';
import 'package:fos_collection/features/accountsync/data/models/account_offline_resp.dart';
import 'package:fos_collection/features/accountsync/domain/entities/account_offline_entity.dart';
import 'package:intl/intl.dart';
import 'package:network/repository/models/result.dart';

import '../../../accounts/domain/entities/account_listing_entity.dart';
import '../datasource/accountsync_db_source_impl.dart';
import 'account_offline_entity_mapper.dart';

abstract class AccountSyncRepository {
  Future<Result<AccountOfflineDataEntity>> fetchAllocatedAccountsForOffline(
      String allocationUser,
      DateTime? lastSyncDate,
      int pageNumber,
      int pageSize);
}

class AccountSyncRepositoryImpl implements AccountSyncRepository {
  late final AccountSyncApi _accountSyncApi;
  late final AccountSyncDBSource _accountSyncDb;

  AccountSyncRepositoryImpl(
      [AccountSyncApi? accountSyncApi, AccountSyncDBSource? accountSyncDb]) {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://localhost:3001/",
        responseType: ResponseType.json,
      ),
    );
    // DioClient().dio;
    dio.options.baseUrl = "http://localhost:3001/";
    _accountSyncApi = accountSyncApi ?? AccountSyncApi(dio);
    _accountSyncDb = accountSyncDb ?? AccountSyncDBSourceImpl();
  }

  @override
  Future<Result<AccountOfflineDataEntity>> fetchAllocatedAccountsForOffline(
      String allocationUser,
      DateTime? lastSyncDate,
      int pageNumber,
      int pageSize) async {
    try {
      AccountOfflineResp response =
          await _accountSyncApi.fetchAllocatedAccountsForOffline(
              allocationUser, lastSyncDate, pageNumber, pageSize);
      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<AccountOfflineEntity> accounts =
              AccountOfflineEntityMapper.mapToEntity(
                  response.data.allocatedAccounts);

          // Save into database
          final accountsForDb =
              AccountOfflineEntityMapper.mapToDbModel(accounts);
          final result = _accountSyncDb.storeAllocatedAccounts(accountsForDb);
          if (!result) {
            return Result.apiFailure("Storage Failure");
          }
          return Result.success(AccountOfflineDataEntity(
              accounts, int.tryParse(response.data.totalCount)));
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
