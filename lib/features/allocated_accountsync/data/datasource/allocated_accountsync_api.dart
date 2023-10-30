import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "package:fos_collection/features/allocated_accountsync/data/models/allocated_account_offline_resp.dart";

part 'allocated_accountsync_api.g.dart';

@RestApi()
abstract class AllocatedAccountSyncApi {
  factory AllocatedAccountSyncApi(Dio dio) = _AllocatedAccountSyncApi;

  @GET("collections/v1/account/allocatedaccountsforoffline")
  Future<AllocatedAccountOfflineResp> fetchAllocatedAccountsForOffline(
    @Query('allocationUser') String allocationUser,
    @Query('lastSynchDate') DateTime? lastSyncDate,
    @Query('pageNumber') int? pageNumber,
    @Query('pageSize') int? pageSize,
  );
}
