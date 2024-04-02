import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../models/remote/landing_page_response_model.dart";

part "landing_page_api.g.dart";

@RestApi()
abstract class LandingPageApi {
  factory LandingPageApi(Dio dio) = _LandingPageApi;

  @GET("account/allocateduserdata")
  Future<LandingPageResponseModel> fetchLandingPageDetails({
    @Query("abm") required bool isSupervisor,
  });
}
