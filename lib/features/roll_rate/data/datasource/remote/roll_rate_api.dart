import "package:retrofit/http.dart";
import "package:dio/dio.dart";

import "../../model/roll_rate_response_model.dart";
part "roll_rate_api.g.dart";

@RestApi()
abstract class RollRateApi {
  factory RollRateApi(Dio dio) = _RollRateApi;

  @GET("account/rollratedashboard")
  Future<RollRateResponseModel> getRollRateDetails();
}
