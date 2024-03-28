import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../models/allocated_account_offline_resp.dart";

part "allocated_accountsync_api.g.dart";

@RestApi()
abstract class AllocatedAccountSyncApi {
  factory AllocatedAccountSyncApi(Dio dio) = _AllocatedAccountSyncApi;

  @GET("account/allocatedaccountsforoffline")
  Future<AllocatedAccountOfflineResp> fetchAllocatedAccountsForOffline(
      {@Query("lastSynchDate") String? lastSyncDate,
      @Query("pageNumber") int? pageNumber,
      @Query("pageSize") int? pageSize,
      @Query("isOffline") bool? isOffline,
      @Query("is3BrokenPTP") bool? is3BrokenPTP,});
}
