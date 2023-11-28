import "package:dio/dio.dart";
import "../../model/online_call_request_model.dart";
import "package:retrofit/retrofit.dart";

import "../../model/online_call_response_model.dart";
part "online_call_api.g.dart";

@RestApi()
abstract class OnlineCallApi {
  factory OnlineCallApi(Dio dio) = _OnlineCallApi;
  @POST("collections/v1/account/makeACall")
  Future<OnlineCallResponseModel> requestOnlineCall({
    @Body() required OnlineCallRequestModel? onlineCallRequestModel
  });
}
