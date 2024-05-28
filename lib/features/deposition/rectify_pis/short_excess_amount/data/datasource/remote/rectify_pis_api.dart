import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/rectify_pis_response_model.dart";

part "rectify_pis_api.g.dart";

@RestApi()
abstract class RectifyPisApi {
  factory RectifyPisApi(Dio dio) = _RectifyPisApi;

  @GET("payment/rectifypayinslip")
  Future<RectifyPisResponseModel> getRectifiedPisDetails({
    @Query("pisNo") String? pisNo,
    @Query("accountType") String? accountType,
    @Query("paymentMode") String? paymentMode,
    @Query("reason") String? reason,
    @Query("reasonType") String? reasonType,
  });
}
