import 'dart:async';

import 'package:bloc/bloc.dart';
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
import "../../data/datasource/my_calendar_api.dart";
import "../../data/repository_impl/my_calendar_repository_impl.dart";
import "../../domain/entities/activities_calendar_entity.dart";
import "../../domain/repositories/my_calendar_repository.dart";

part 'my_calendar_event.dart';

part 'my_calendar_state.dart';

class MyCalendarBloc extends Bloc<MyCalendarEvent, MyCalendarDataState> {
  late AllocatedAccountsRepository accountListingRepository;
  late MyCalendarRepository _myCalendarRepository;
  late NetworkConnectivityInfo connectivityInfo;

  MyCalendarBloc(
      {AllocatedAccountsRepository? accountListingRepo,
      MyCalendarRepository? myCalendarRepository,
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
    _myCalendarRepository = myCalendarRepository ??
        MyCalendarRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            myCalendarApi: MyCalendarApi(CollectionNetworkClient().dio));
    on<ChangeCalendarFormat>(_changeCalendarFormat);
    on<AllocatedAccountsApiEvent>(_allocatedAccountsApi);
    on<ActivitiesCalendarApiEvent>(_activitiesCalendarApi);
  }

  FutureOr<void> _activitiesCalendarApi(ActivitiesCalendarApiEvent event,
      Emitter<MyCalendarDataState> emit) async {
    emit(state.copyWith(
      myCalendarScreenStatus: MyCalendarScreenStatus.loading,
      calendarNudgeType: CalendarNudgeType.none,
    ));
    final Result<List<ActivitiesCalendarEntity>> result =
        await _myCalendarRepository.fetchCalendarActivities(
            DateTimeHelper.changeDateFormatCalendarDate(
                event.startDate ?? DateTime.now()),
            DateTimeHelper.changeDateFormatCalendarDate(
                event.endDate ?? DateTime.now()));
    if (result is Success<List<ActivitiesCalendarEntity>>) {
      if (result.data.isNotEmpty) {
        emit(state.copyWith(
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
    allocatedAccountsReqEntity.calendarDate =
        DateTimeHelper.changeDateFormatCalendarDate(
            event.date ?? DateTime.now());
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository
            .fetchAllocatedAccounts(allocatedAccountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      if (result.data.allocatedAccounts.isNotEmpty) {
        filterListAllocatedAccounts(result.data);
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
      AllocatedAccountDataEntity allocatedAccountDataEntity) {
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
        ));
      } else {
        emit(state.copyWith(
          myCalendarScreenStatus: MyCalendarScreenStatus.none,
          currentCalendarFormat: event.currentCalendarFormat,
          toggleCalendarFormat: event.toggleCalendarFormat,
          calendarNudgeType: CalendarNudgeType.none,
          allAllocatedAccounts: [],
          followUpAllocatedAccounts: [],
          cycleDueAllocatedAccounts: [],
          ptpAllocatedAccounts: [],
          activitiesCalendar: [],
        ));
      }
    } else {
      emit(state.copyWith(
        myCalendarScreenStatus: MyCalendarScreenStatus.none,
        currentCalendarFormat: event.currentCalendarFormat,
        toggleCalendarFormat: event.toggleCalendarFormat,
        calendarNudgeType: CalendarNudgeType.none,
        allAllocatedAccounts: [],
        followUpAllocatedAccounts: [],
        cycleDueAllocatedAccounts: [],
        ptpAllocatedAccounts: [],
        activitiesCalendar: [],
      ));
    }
  }
}
