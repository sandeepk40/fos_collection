import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../model/activities_calendar_res_model.dart";

part "my_calendar_api.g.dart";

@RestApi()
abstract class MyCalendarApi {
  factory MyCalendarApi(Dio dio) = _MyCalendarApi;

  @GET("user/weekwiseview")
  Future<ActivitiesCalendarRespModel> fetchCalendarActivities(
      @Query("startDate") String? startDate, @Query("endDate") String? endDate);
}
