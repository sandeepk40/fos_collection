import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../models/send_error_api_details_resp.dart";

part "common_service_api.g.dart";

@RestApi()
abstract class CommonServiceApi {
  factory CommonServiceApi(Dio dio) = _CommonServiceApi;

  @POST("error/apidetails")
  Future<SendErrorApiDetailsResp> sendErrorApiDetails({
    @Body() required Map<String, dynamic> requestBody,
  });
}
