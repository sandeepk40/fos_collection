import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/my_teams_details_response_model.dart";

part "my_teams_details_api.g.dart";

@RestApi()
abstract class MyTeamsDetailsApi {
  factory MyTeamsDetailsApi(Dio dio) = _MyTeamsDetailsApi;

  @GET("account/team-activity-details")
  Future<MyTeamsDetailsResponseModel> getMyTeamsDetails();
}
