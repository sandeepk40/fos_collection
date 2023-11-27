import "package:dio/dio.dart";
import "package:fos_collection/features/account_details/data/model/online_call_request_model.dart";
import "../../model/account_details_response_model.dart";
import "package:retrofit/retrofit.dart";
part "online_call_api.g.dart";

@RestApi()
abstract class OnlineCallApi {
  factory OnlineCallApi(Dio dio) = _OnlineCallApi;
  @POST("collections/v1/account/makeACall")
  Future<AccountDetailsResponseModel> requestOnlineCall({
    @Body() required OnlineCallRequestModel? onlineCallRequestModel
  });
}
