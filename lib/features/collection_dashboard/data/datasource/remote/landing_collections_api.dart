import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../models/landing_collections_response_model.dart";
part "landing_collections_api.g.dart";

@RestApi()
abstract class LandingCollectionsApi {
  factory LandingCollectionsApi(Dio dio) = _LandingCollectionsApi;

  @GET("collections/v1/users/user")
  Future<LandingCollectionsResponseModel> fetchLandingCollectionsData();
}
