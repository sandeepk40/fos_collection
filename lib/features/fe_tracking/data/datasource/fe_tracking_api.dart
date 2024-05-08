import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../model/fe_tracking_response_model.dart";

part "fe_tracking_api.g.dart";

@RestApi()
abstract class FETrackingApi {
  factory FETrackingApi(Dio dio) = _FETrackingApi;

  @GET("disposition/latlong")
  Future<FETrackingResponseModel> getFETrackingList(
      {@Query("userIds") String? userIds});
}
