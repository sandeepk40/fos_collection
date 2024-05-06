import "package:retrofit/http.dart";
import "package:dio/dio.dart";

import "../model/srp_response_model.dart";

part "srp_api.g.dart";

@RestApi()
abstract class SRPApi {
  factory SRPApi(Dio dio) = _SRPApi;

  @GET("account/srp-accounts")
  Future<SRPResponseModel> getSRPDetails();
}
