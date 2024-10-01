import "package:network/repository/models/result.dart";

import "../entities/week_view_calendar_entity.dart";

abstract class WeekViewCalendarRepository {
  Future<Result<List<WeekViewCalendarEntity>>> fetchCalendarWeekView(
      String startDate, String endDate, String sapCode);
}
