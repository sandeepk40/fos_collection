import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/week_view_calendar_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/week_view_calendar_repository.dart";
import "../datasource/week_view_calendar_api.dart";
import "../model/week_view_calendar_res_model.dart";

class WeekViewCalendarRepositoryImpl extends WeekViewCalendarRepository {
  final NetworkConnectivityInfo networkInfo;
  late WeekViewCalendarApi _weekViewCalendarApi;

  WeekViewCalendarRepositoryImpl(
      {required this.networkInfo, WeekViewCalendarApi? weekViewCalendarApi}) {
    _weekViewCalendarApi = weekViewCalendarApi ??
        WeekViewCalendarApi(
            CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result<List<WeekViewCalendarEntity>>> fetchCalendarWeekView(
      String startDate, String endDate, String sapCode) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      WeekViewCalendarRespModel response = await _weekViewCalendarApi
          .fetchCalendarWeekView(startDate, endDate, sapCode);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapDispositionHistoryEntity(response.data));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<WeekViewCalendarEntity> mapDispositionHistoryEntity(
      List<WeekViewCalendarModel>? activitiesCalendar) {
    return activitiesCalendar
            ?.map((obj) => WeekViewCalendarEntity(
                  calendarNudgeType: (obj.total ?? 0) >= kMaximumThresHold
                      ? CalendarNudgeType.highActivity
                      : (obj.total ?? 0) < kMaximumThresHold &&
                              (obj.total ?? 0) > kMinimumThresHold
                          ? CalendarNudgeType.none
                          : CalendarNudgeType.lowActivity,
                  date: obj.date ?? "",
                  ptpCount: obj.ptpCount ?? 0,
                  followupCount: obj.followupCount ?? 0,
                  cycleCount: obj.cycleCount ?? 0,
                  total: obj.total ?? 0,
                ))
            .toList() ??
        [];
  }
}
