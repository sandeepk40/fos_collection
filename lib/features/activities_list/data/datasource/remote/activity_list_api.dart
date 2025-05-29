import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/activity_list_deatils_response_model.dart";

part "activity_list_api.g.dart";

@RestApi()
abstract class ActivityListApi {
  factory ActivityListApi(Dio dio) = _ActivityListApi;

  @GET("account/detailed-activity-list-ftd")
  Future<ActivityListDeatilsResponseModel> getActivityList();
}
