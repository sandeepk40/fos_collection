import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../models/config_response_model.dart";
part "config_api.g.dart";

@RestApi()
abstract class ConfigApi {
  factory ConfigApi(Dio dio) = _ConfigApi;

  @GET("master/api/v1/config")
  Future<ConfigResponseModel> fetchConfigData();
}
