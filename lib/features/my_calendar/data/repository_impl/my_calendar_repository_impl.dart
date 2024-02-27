import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/activities_calendar_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/my_calendar_repository.dart";
import "../datasource/my_calendar_api.dart";
import "../model/activities_calendar_res_model.dart";

class MyCalendarRepositoryImpl extends MyCalendarRepository {
  final NetworkConnectivityInfo networkInfo;
  late MyCalendarApi _myCalendarApi;

  MyCalendarRepositoryImpl(
      {required this.networkInfo, MyCalendarApi? myCalendarApi}) {
    _myCalendarApi = myCalendarApi ??
        MyCalendarApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result<List<ActivitiesCalendarEntity>>> fetchCalendarActivities(
      String startDate, String endDate) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ActivitiesCalendarRespModel response =
          await _myCalendarApi.fetchCalendarActivities(startDate, endDate);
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

  List<ActivitiesCalendarEntity> mapDispositionHistoryEntity(
      List<ActiivtyCalendarModel>? activitiesCalendar) {
    return activitiesCalendar
            ?.map((obj) => ActivitiesCalendarEntity(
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
