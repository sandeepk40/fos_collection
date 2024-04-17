import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/refresh_collection_summary_response_model.dart";

part "refresh_collection_summary_api.g.dart";

@RestApi()
abstract class RefreshCollectionSummaryApi {
  factory RefreshCollectionSummaryApi(Dio dio) = _RefreshCollectionSummaryApi;

  @POST("account/refresh/team-activity-details")
  Future<RefreshCollectionsSummaryResponseModel> refreshActivityDetails();
}
