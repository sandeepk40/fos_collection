import "package:dio/dio.dart";
import "package:fos_collection/features/account_details/data/model/online_call_request_model.dart";
import "../../model/account_details_response_model.dart";
import "package:retrofit/retrofit.dart";
part "account_details_api.g.dart";

@RestApi()
abstract class AccountDetailsApi {
  factory AccountDetailsApi(Dio dio) = _AccountDetailsApi;

  @GET("collections/v1/account/accountdetails")
  Future<AccountDetailsResponseModel> fetchAccountDetails({
    @Query("hpaNo") String? hpaNumber,
  });
  @POST("collections/v1/account/makeACall")
  Future<AccountDetailsResponseModel> requestOnlineCall({
    @Body() required OnlineCallRequestModel? onlineCallRequestModel
  });
}
