import "package:dio/dio.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:retrofit/retrofit.dart";
part "ptp_mom_master_data_api.g.dart";

@RestApi()
abstract class PTPMOMMasterDataApi {
  factory PTPMOMMasterDataApi(Dio dio) = _PTPMOMMasterDataApi;

  @GET("collections/v1/account/getDispositions")
  Future<PTPMOMMasterDataOfflineResp> fetchAllocatedAccountsForOffline();
}
