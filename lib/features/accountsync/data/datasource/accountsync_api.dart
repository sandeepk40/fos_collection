import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "package:fos_collection/features/accountsync/data/models/account_offline_resp.dart";

part 'accountsync_api.g.dart';

@RestApi()
abstract class AccountSyncApi {
  factory AccountSyncApi(Dio dio) = _AccountSyncApi;

  @GET("account/allocatedAccountsForOffline")
  Future<AccountOfflineResp> fetchAllocatedAccountsForOffline(
    @Query('allocationUser') String allocationUser,
    @Query('lastSynchDate') DateTime? lastSyncDate,
    @Query('pageNumber') int? pageNumber,
    @Query('pageNumber') int? pageSize,
  );
}
