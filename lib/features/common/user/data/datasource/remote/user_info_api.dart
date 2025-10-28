import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../models/user_access_reponse_model.dart";
import "../../models/user_info_response_model.dart";
// import "../../models/user_lmsfinnoneaccess_reponse_model.dart";

part "user_info_api.g.dart";

@RestApi()
abstract class UserInfoApi {
  factory UserInfoApi(Dio dio) = _UserInfoApi;

  @GET("users/user")
  Future<UserInfoResponseModel> fetchLandingCollectionsData();

  @GET("datamart/user/lmsfinnoneaccess")
  Future<UserAccessResponseModel> fetchUserLmsFinnoneAccessData({
    @Query("userId") String? userId,
  });
}
