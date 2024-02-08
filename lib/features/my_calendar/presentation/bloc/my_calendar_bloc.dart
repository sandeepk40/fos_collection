import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:database/collection/data_sync/allocated_accounts_filters_db_datasource.dart";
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
import "../../../accounts/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "../../../accounts/account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "../../../accounts/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../common/account/data/datasource/remote/call_status_api.dart";
import "../../../common/account/data/datasource/remote/online_call_api.dart";
import "../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../common/account/data/repository_imp/call_status_repository_impl.dart";
import "../../../common/account/data/repository_imp/online_call_repository_impl.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../common/account/domain/repositories/call_status_repository.dart";
import "../../../common/account/domain/repositories/online_call_repository.dart";

part 'my_calendar_event.dart';

part 'my_calendar_state.dart';

class MyCalendarBloc extends Bloc<MyCalendarEvent, MyCalendarDataState> {
  late AllocatedAccountsRepository accountListingRepository;
  late NetworkConnectivityInfo connectivityInfo;

  MyCalendarBloc(
      {AllocatedAccountsRepository? accountListingRepo,
      NetworkConnectivityInfo? connectivityInfo})
      : super(MyCalendarDataState(calendarFormat: CalendarFormat.week)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    on<ChangeCalendarFormat>(_changeCalendarFormat);
    on<AllocatedAccountsApiEvent>(_allocatedAccountsApi);
  }

  FutureOr<void> _allocatedAccountsApi(AllocatedAccountsApiEvent event,
      Emitter<MyCalendarDataState> emit) async {
    emit(
        state.copyWith(myCalendarScreenStatus: MyCalendarScreenStatus.loading));
    AllocatedAccountsReqEntity allocatedAccountsReqEntity =
        AllocatedAccountsReqEntity();
    allocatedAccountsReqEntity.calendarDate =
        DateTimeHelper.changeDateFormatCalendarDate(
            event.startDate ?? DateTime.now());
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
            myCalendarScreenStatus:
                MyCalendarScreenStatus.allocatedAccountsNotFound));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          allAllocatedAccounts: [],
          followUpAllocatedAccounts: [],
          cycleDueAllocatedAccounts: [],
          ptpAllocatedAccounts: [],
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
          myCalendarScreenStatus:
              MyCalendarScreenStatus.allocatedAccountsNotFound));
    }
  }

  FutureOr<void> _changeCalendarFormat(
      ChangeCalendarFormat event, Emitter<MyCalendarDataState> emit) async {
    emit(state.copyWith(calendarFormat: event.calendarFormat));
  }
}
