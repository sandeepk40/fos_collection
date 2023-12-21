import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../models/user_info_response_model.dart";

part "user_info_api.g.dart";

@RestApi()
abstract class UserInfoApi {
  factory UserInfoApi(Dio dio) = _UserInfoApi;

  @GET("users/user")
  Future<UserInfoResponseModel> fetchLandingCollectionsData();
}
