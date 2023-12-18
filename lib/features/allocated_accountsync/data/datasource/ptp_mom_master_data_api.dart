import "package:dio/dio.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:retrofit/retrofit.dart";

import "../../../payment/data/model/receipt_number_res_model.dart";
import "../models/ptp_mom_config_collections_data_response.dart";
part "ptp_mom_master_data_api.g.dart";

@RestApi()
abstract class PTPMOMMasterDataApi {
  factory PTPMOMMasterDataApi(Dio dio) = _PTPMOMMasterDataApi;

  @GET("collections/v1/api/v1/disposition-master")
  Future<PTPMOMMasterDataOfflineResp> fetchPtpMomMasterData();

  @GET("collections/v1/api/v1/config/collections")
  Future<PTPMOMConfigCollectionsDataResp> fetchPtpMomCollectionsData();

  @GET("collections/v1/api/v1/payment/get-receipt-numbers")
  Future<ReceiptNumberResponseModel> getReceiptNumbers({
    @Query("accountType") String? accountType,
  });
}
