import "dart:io";

import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/performance_details_response_model.dart";

part "performance_details_api.g.dart";

@RestApi()
abstract class PerformanceDetailsApi {
  factory PerformanceDetailsApi(Dio dio) = _PerformanceDetailsApi;

  @POST("account/reportee-matrix")
  Future<PerformanceDetailsResponseModel> getReporteesPerformanceDetails({
    @Header("userId") required String userId ,
    @Body() required Map<String, dynamic> requestValues,
  });
}