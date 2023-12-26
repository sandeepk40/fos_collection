import "package:dio/dio.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:retrofit/retrofit.dart";

part "online_call_api.g.dart";

@RestApi()
abstract class OnlineCallApi {
  factory OnlineCallApi(Dio dio) = _OnlineCallApi;
  @POST("knowlarity/call")
  Future<OnlineCallResponseModel> requestOnlineCall(
      {@Body() required OnlineCallRequestModel? onlineCallRequestModel});
}
