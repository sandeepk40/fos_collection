import "package:network/repository/models/result.dart";

import "../entities/activities_calendar_entity.dart";

abstract class MyCalendarRepository {
  Future<Result<List<ActivitiesCalendarEntity>>> fetchCalendarActivities(
      String startDate, String endDate);
}
