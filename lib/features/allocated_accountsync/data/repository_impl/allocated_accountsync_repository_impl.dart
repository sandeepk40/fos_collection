import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/repository/models/result.dart';

import 'package:fos_collection/features/allocated_accountsync/data/datasource/allocated_accountsync_api.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_offline_resp.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/entities/allocated_account_offline_entity.dart';
import 'package:fos_collection/features/allocated_accountsync/data/datasource/allocated_accountsync_db_source_impl.dart';
import 'package:fos_collection/features/allocated_accountsync/data/repository_impl/allocated_account_offline_entity_mapper.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/repository/allocated_accountsync_repository.dart';

class AllocatedAccountSyncRepositoryImpl implements AllocatedAccountSyncRepository {
  late final AllocatedAccountSyncApi _accountSyncApi;
  late final AllocatedAccountSyncDBSource _accountSyncDb;

  AllocatedAccountSyncRepositoryImpl(
      [AllocatedAccountSyncApi? accountSyncApi, AllocatedAccountSyncDBSource? accountSyncDb]) {
    // Dio dio = Dio(
    //   BaseOptions(
    //     baseUrl: "https://api-dev.mmfsl.com/",
    //     responseType: ResponseType.json,
    //   ),
    // );
    _accountSyncApi = accountSyncApi ?? AllocatedAccountSyncApi(DioClient().dio);
    _accountSyncDb = accountSyncDb ?? AllocatedAccountSyncDBSourceImpl();
  }

  @override
  Future<Result<AllocatedAccountOfflineDataEntity>> fetchAllocatedAccountsForOffline(
      DateTime? lastSyncDate,
      int pageNumber,
      int pageSize) async {
    try {
      String? dateString = lastSyncDate != null ? DateFormat("dd/MM/yyyy").format(lastSyncDate) : null;
      AllocatedAccountOfflineResp response =
          await _accountSyncApi.fetchAllocatedAccountsForOffline(
              dateString, pageNumber, pageSize);
      print("response offline-> ${response}");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          List<AllocatedAccountOfflineEntity> accounts =
              AllocatedAccountOfflineEntityMapper.mapToEntity(
                  response.data?.allocatedAccounts ?? []);
          print("response offlin list-> ${accounts}");

          // Save into database
          final accountsForDb =
              AllocatedAccountOfflineEntityMapper.mapToDbModel(accounts);
          final result = _accountSyncDb.storeAllocatedAccounts(accountsForDb);
          if (!result) {
            return Result.apiFailure("Storage Failure");
          }
          return Result.success(AllocatedAccountOfflineDataEntity(
              accounts, response.data?.totalCount));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } on Exception catch (e) {
      print("response offlin exception-> ${e}");
      return Result.apiFailure(e);
    } catch (e) {
      print("response offline exception 11-> ${e}");
      return Result.apiFailure(e);
    }
  }

  @override
  bool clearOutDatedAccountsFromDB(DateTime lastSyncDate) {
    return _accountSyncDb.clearAllocatedAccountsOldThan(lastSyncDate);
  }
}
