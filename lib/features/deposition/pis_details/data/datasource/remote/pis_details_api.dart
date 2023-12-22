import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/pis_details_response_model.dart";
part "pis_details_api.g.dart";

@RestApi()
abstract class PISDetailsApi {
  factory PISDetailsApi(Dio dio) = _PISDetailsApi;

  @GET("payment/pisdetails")
  Future<PISDetailsResponseModel> getPISDetails(
      {@Query("payInSlipNo") String? payInSlipNo});
}
