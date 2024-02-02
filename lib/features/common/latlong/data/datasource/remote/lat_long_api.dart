import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/lat_long_response_model.dart";
part "../../../../../common/latlong/data/datasource/remote/lat_long_api.g.dart";

@RestApi()
abstract class LatLongApi {
  factory LatLongApi(Dio dio) = _LatLongApi;

  @GET("latlong/lat-long")
  Future<LatLongResponseModel> fetchLatLong({
    @Query("address") String? address,
  });
}