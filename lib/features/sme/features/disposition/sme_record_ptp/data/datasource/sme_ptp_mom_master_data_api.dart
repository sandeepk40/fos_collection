import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../../../../../data_sync/inbound/data/models/ptp_mom_master_data_offline_resp.dart";

part "sme_ptp_mom_master_data_api.g.dart";

@RestApi()
abstract class SMEPTPMOMMasterDataApi {
  factory SMEPTPMOMMasterDataApi(Dio dio) = _SMEPTPMOMMasterDataApi;

  @GET("master/api/v1/disposition")
  Future<PTPMOMMasterDataOfflineResp> smefetchPtpMomMasterData({
    @Query("isSme") bool? isSME,
  });
}
