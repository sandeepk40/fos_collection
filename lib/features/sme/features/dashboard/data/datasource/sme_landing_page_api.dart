import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../models/remote/sme_landing_page_response_model.dart";

part "sme_landing_page_api.g.dart";

@RestApi()
abstract class SmeLandingPageApi {
  factory SmeLandingPageApi(Dio dio) = _SmeLandingPageApi;

  @GET("sme/allocated-user-data")
  Future<SmeLandingPageResponseModel> fetchLandingPageDetails(
      {@Query("sapCode") String? sapCode});
}
