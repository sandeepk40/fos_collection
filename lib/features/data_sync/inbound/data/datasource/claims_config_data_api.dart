import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../models/claims_config_data_resp.dart";
part "claims_config_data_api.g.dart";

@RestApi()
abstract class ClaimsConfigDataApi {
  factory ClaimsConfigDataApi(Dio dio) = _ClaimsConfigDataApi;

  @GET("master/api/v1/config/claims-config")
  Future<ClaimsConfigDataResp> fetchClaimsConfigData();
}
