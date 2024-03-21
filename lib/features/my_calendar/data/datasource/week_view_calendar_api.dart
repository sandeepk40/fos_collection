import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../model/week_view_calendar_res_model.dart";

part "week_view_calendar_api.g.dart";

@RestApi()
abstract class WeekViewCalendarApi {
  factory WeekViewCalendarApi(Dio dio) = _WeekViewCalendarApi;

  @GET("user/weekwiseview")
  Future<WeekViewCalendarRespModel> fetchCalendarWeekView(
      @Query("startDate") String? startDate,
      @Query("endDate") String? endDate,
      @Query("userDateId") String? userDateId);
}
