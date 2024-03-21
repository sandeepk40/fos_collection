import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:table_calendar/table_calendar.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../../../network/network_service.dart";
import "../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../common/user/data/models/user_info_response_model.dart";
import "../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../common/user/domain/repository/user_info_repository.dart";
import "../../data/datasource/week_view_calendar_api.dart";
import "../../data/repository_impl/week_view_calendar_repository_impl.dart";
import "../../domain/entities/repostee_details_entity.dart";
import "../../domain/entities/week_view_calendar_entity.dart";
import "../../domain/repositories/week_view_calendar_repository.dart";

part 'my_calendar_event.dart';

part 'my_calendar_state.dart';

class MyCalendarBloc extends Bloc<MyCalendarEvent, MyCalendarDataState> {
  late AllocatedAccountsRepository accountListingRepository;
  late WeekViewCalendarRepository _weekViewCalendarRepository;
  late NetworkConnectivityInfo connectivityInfo;
  late UserInfoRepository userInfoRepository;

  MyCalendarBloc(
      {AllocatedAccountsRepository? accountListingRepo,
      WeekViewCalendarRepository? weekViewCalendarRepository,
      UserInfoRepository? userInfoRepository,
      NetworkConnectivityInfo? connectivityInfo})
      : super(MyCalendarDataState(
            toggleCalendarFormat: CalendarFormat.week,
            currentCalendarFormat: CalendarFormat.week)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    _weekViewCalendarRepository = weekViewCalendarRepository ??
        WeekViewCalendarRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            weekViewCalendarApi:
                WeekViewCalendarApi(CollectionNetworkClient().dio));
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    on<ChangeCalendarFormat>(_changeCalendarFormat);
    on<AllocatedAccountsApiEvent>(_allocatedAccountsApi);
    on<ActivitiesCalendarApiEvent>(_activitiesCalendarApi);
    on<ChangedCalendarMonthEvent>(_changedCalendarMonth);
    on<IntialHeatIntensityApiEvent>(_intialHeatIntensityApiEvent);
  }

  FutureOr<void> _intialHeatIntensityApiEvent(IntialHeatIntensityApiEvent event,
      Emitter<MyCalendarDataState> emit) async {
    bool isConnected = await connectivityInfo.isConnected();
    UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();
    List<ReporteeDetailsEntity> reportees = userInfoEntity.reporteesList
            ?.map((obj) =>
                ReporteeDetailsEntity(name: obj.userName, sapCode: obj.sapCode))
            .toList() ??
        [];
    if (reportees.isNotEmpty) {
      reportees.sort((a, b) => (a.name ?? "").compareTo(b.name ?? ""));
      reportees.insert(0, ReporteeDetailsEntity());
    }

    emit(state.copyWith(
      toggleCalendarFormat: CalendarFormat.week,
      currentCalendarFormat: CalendarFormat.week,
      allAllocatedAccounts: [],
      followUpAllocatedAccounts: [],
      cycleDueAllocatedAccounts: [],
      ptpAllocatedAccounts: [],
      activitiesCalendar: [],
      userInfoEntity: userInfoEntity,
      selectedReportee: event.selectedReporteeDetailsEntity,
      reporteeDetailsEntity: reportees,
      calendarNudgeType: CalendarNudgeType.none,
      isConnected: isConnected,
      myCalendarScreenStatus: MyCalendarScreenStatus.loading,
    ));
    if (isConnected) {
      final Result<List<WeekViewCalendarEntity>> result =
          await _weekViewCalendarRepository.fetchCalendarWeekView(
              DateTimeHelper.changeDateFormatCalendarDate(DateTime.now()),
              DateTimeHelper.changeDateFormatCalendarDate(
                  DateTimeHelper.getLastDayCalendar()),
              state.selectedReportee?.sapCode ?? "");
      if (result is Success<List<WeekViewCalendarEntity>>) {
        if (result.data.isNotEmpty) {
          List<DateTime> highIntensityDates = [];
          List<DateTime> lowIntensityDates = [];
          for (int i = 0; i < result.data.length; i++) {
            WeekViewCalendarEntity weekViewCalendarEntity = result.data[i];
            if (weekViewCalendarEntity.total >= kMaximumThresHold) {
              highIntensityDates.add(DateTimeHelper.getCalendarDateFromString(
                  weekViewCalendarEntity.date));
            } else if (weekViewCalendarEntity.total <= kMinimumThresHold) {
              lowIntensityDates.add(DateTimeHelper.getCalendarDateFromString(
                  weekViewCalendarEntity.date));
            }
          }
          emit(state.copyWith(
            highIntensityDates: highIntensityDates,
            lowIntensityDates: lowIntensityDates,
            myCalendarScreenStatus: MyCalendarScreenStatus.updateHeatIntensity,
          ));
        }
      }
    }
    await _allocatedAccountsApi(
        AllocatedAccountsApiEvent(date: DateTime.now()), emit);
  }

  FutureOr<void> _changedCalendarMonth(ChangedCalendarMonthEvent event,
      Emitter<MyCalendarDataState> emit) async {
    emit(state.copyWith(
        allAllocatedAccounts: [],
        followUpAllocatedAccounts: [],
        cycleDueAllocatedAccounts: [],
        ptpAllocatedAccounts: [],
        activitiesCalendar: [],
        myCalendarScreenStatus: MyCalendarScreenStatus.changedCalendarMonth));
  }

  FutureOr<void> _activitiesCalendarApi(ActivitiesCalendarApiEvent event,
      Emitter<MyCalendarDataState> emit) async {
    emit(state.copyWith(
      myCalendarScreenStatus: MyCalendarScreenStatus.loading,
      calendarNudgeType: CalendarNudgeType.none,
      currentCalendarFormat: event.currentCalendarFormat,
      toggleCalendarFormat: event.toggleCalendarFormat,
      rangeStartDate: event.startDate,
      rangeEndDate: event.endDate,
      selectedDate: DateTime.now(),
    ));
    final Result<List<WeekViewCalendarEntity>> result =
        await _weekViewCalendarRepository.fetchCalendarWeekView(
            DateTimeHelper.changeDateFormatCalendarDate(
                event.startDate ?? DateTime.now()),
            DateTimeHelper.changeDateFormatCalendarDate(
                event.endDate ?? DateTime.now()),
            state.selectedReportee?.sapCode ?? "");
    if (result is Success<List<WeekViewCalendarEntity>>) {
      if (result.data.isNotEmpty) {
        emit(state.copyWith(
            allCount:
                result.data.fold(0, (sum, element) => sum! + element.total),
            followUpCount: result.data
                .fold(0, (sum, element) => sum! + element.followupCount),
            cycleDueCount: result.data
                .fold(0, (sum, element) => sum! + element.cycleCount),
            ptpCount:
                result.data.fold(0, (sum, element) => sum! + element.ptpCount),
            allAllocatedAccounts: [],
            followUpAllocatedAccounts: [],
            cycleDueAllocatedAccounts: [],
            ptpAllocatedAccounts: [],
            activitiesCalendar: result.data,
            calendarNudgeType: CalendarNudgeType.none,
            myCalendarScreenStatus:
                MyCalendarScreenStatus.allocatedAccountsSuccess));
      } else {
        emit(state.copyWith(
            allAllocatedAccounts: [],
            followUpAllocatedAccounts: [],
            cycleDueAllocatedAccounts: [],
            ptpAllocatedAccounts: [],
            activitiesCalendar: [],
            myCalendarScreenStatus:
                MyCalendarScreenStatus.allocatedAccountsNotFound));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          allAllocatedAccounts: [],
          followUpAllocatedAccounts: [],
          cycleDueAllocatedAccounts: [],
          ptpAllocatedAccounts: [],
          activitiesCalendar: [],
          myCalendarScreenStatus:
              MyCalendarScreenStatus.allocatedAccountsFailure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _allocatedAccountsApi(AllocatedAccountsApiEvent event,
      Emitter<MyCalendarDataState> emit) async {
    emit(state.copyWith(
        calendarNudgeType: CalendarNudgeType.none,
        myCalendarScreenStatus: MyCalendarScreenStatus.loading,
        currentCalendarFormat: event.currentCalendarFormat,
        toggleCalendarFormat: event.toggleCalendarFormat,
        selectedDate: event.date));
    AllocatedAccountsReqEntity allocatedAccountsReqEntity =
        AllocatedAccountsReqEntity();
    allocatedAccountsReqEntity.sapCode = state.selectedReportee?.sapCode ?? "";
    allocatedAccountsReqEntity.calendarDate =
        DateTimeHelper.changeDateFormatCalendarDate(
            event.date ?? DateTime.now());
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository
            .fetchAllocatedAccounts(allocatedAccountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      if (result.data.allocatedAccounts.isNotEmpty) {
        filterListAllocatedAccounts(result.data, event.calendarActivityType);
      } else {
        emit(state.copyWith(
            allAllocatedAccounts: [],
            followUpAllocatedAccounts: [],
            cycleDueAllocatedAccounts: [],
            ptpAllocatedAccounts: [],
            activitiesCalendar: [],
            myCalendarScreenStatus:
                MyCalendarScreenStatus.allocatedAccountsNotFound));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          allAllocatedAccounts: [],
          followUpAllocatedAccounts: [],
          cycleDueAllocatedAccounts: [],
          ptpAllocatedAccounts: [],
          activitiesCalendar: [],
          myCalendarScreenStatus:
              MyCalendarScreenStatus.allocatedAccountsFailure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> filterListAllocatedAccounts(
      AllocatedAccountDataEntity allocatedAccountDataEntity,
      CalendarActivityType? calendarActivityType) {
    List<AllocatedAccountEntity> allAllocatedAccounts =
        allocatedAccountDataEntity.allocatedAccounts
            .where((obj) =>
                obj.isPTP == true ||
                obj.isFollowup == true ||
                obj.isCycleDue == true)
            .toList();

    if (allAllocatedAccounts.isNotEmpty) {
      CalendarNudgeType calendarNudgeType = CalendarNudgeType.none;
      if (allAllocatedAccounts.length >= kMaximumThresHold) {
        calendarNudgeType = CalendarNudgeType.highActivity;
      } else if (allAllocatedAccounts.length < kMaximumThresHold &&
          allAllocatedAccounts.length > kMinimumThresHold) {
        calendarNudgeType = CalendarNudgeType.none;
      } else {
        calendarNudgeType = CalendarNudgeType.lowActivity;
      }

      List<AllocatedAccountEntity> ptpAllocatedAccounts =
          allocatedAccountDataEntity.allocatedAccounts
              .where((obj) => obj.isPTP == true)
              .toList();

      List<AllocatedAccountEntity> cycleDueAllocatedAccounts =
          allocatedAccountDataEntity.allocatedAccounts
              .where((obj) => obj.isCycleDue == true)
              .toList();

      List<AllocatedAccountEntity> followUpAllocatedAccounts =
          allocatedAccountDataEntity.allocatedAccounts
              .where((obj) => obj.isFollowup == true)
              .toList();

      emit(state.copyWith(
          calendarNudgeType: calendarNudgeType,
          allAllocatedAccounts: allAllocatedAccounts,
          followUpAllocatedAccounts: followUpAllocatedAccounts,
          cycleDueAllocatedAccounts: cycleDueAllocatedAccounts,
          ptpAllocatedAccounts: ptpAllocatedAccounts,
          calendarActivityType: calendarActivityType,
          myCalendarScreenStatus:
              MyCalendarScreenStatus.allocatedAccountsSuccess));
    } else {
      emit(state.copyWith(
          allAllocatedAccounts: [],
          followUpAllocatedAccounts: [],
          cycleDueAllocatedAccounts: [],
          ptpAllocatedAccounts: [],
          activitiesCalendar: [],
          myCalendarScreenStatus:
              MyCalendarScreenStatus.allocatedAccountsNotFound));
    }
  }

  FutureOr<void> _changeCalendarFormat(
      ChangeCalendarFormat event, Emitter<MyCalendarDataState> emit) async {
    if (event.isToggleCalendar) {
      if (event.toggleCalendarFormat == CalendarFormat.week) {
        add(AllocatedAccountsApiEvent(
            date: event.date,
            currentCalendarFormat: event.currentCalendarFormat,
            toggleCalendarFormat: event.toggleCalendarFormat,
            calendarActivityType: event.calendarActivityType));
      } else {
        add(ActivitiesCalendarApiEvent(
          startDate: DateTime.now(),
          endDate: DateTime(DateTime.now().year, DateTime.now().month,
              (DateTime.now().day) + DateTimeHelper.getDaysLeftTillSaturday()),
          currentCalendarFormat: event.currentCalendarFormat,
          toggleCalendarFormat: event.toggleCalendarFormat,
        ));
      }
    } else {
      emit(state.copyWith(
        currentCalendarFormat: event.currentCalendarFormat,
        toggleCalendarFormat: event.toggleCalendarFormat,
      ));
    }
  }
}
