import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/online_call_model/online_call_request_model.dart";
import "../../model/online_call_model/online_call_response_model.dart";
part "online_call_api.g.dart";

@RestApi()
abstract class OnlineCallApi {
  factory OnlineCallApi(Dio dio) = _OnlineCallApi;
  @POST("collections/v1/knowlarity/call")
  Future<OnlineCallResponseModel> requestOnlineCall({
    @Body() required OnlineCallRequestModel? onlineCallRequestModel
  });
}
