import "dart:convert";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/my_calendar/presentation/bloc/my_calendar_bloc.dart";
import "package:fos_collection/features/my_calendar/presentation/ui/my_calendar_screen_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "package:table_calendar/table_calendar.dart";

final allocatedAccountsSuccess = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":""},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":true,"accountStatus":"NPC","allocatedUser":true,"firstName":"RAJENDRA KUMAR SHARMA","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":false,"accountStatus":"HBC","allocatedUser":true,"firstName":"DINESH KUMAR","lastName":"SHARMA","isPtp": true,"isFollowup": false,"isCycleDue": false}]}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":[""]}}''');

AllocatedAccountRespModel allocatedAccountSuccessRes =
    AllocatedAccountRespModel.fromJson(allocatedAccountsSuccess);

AllocatedAccountRespModel allocatedAccountFailureRes =
    AllocatedAccountRespModel.fromJson(failureResponse);

class MockAllocatedAccountApi extends Mock implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? calendarDate,
    String? searchText,
    bool? globalSearch,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? isLastCurrentMonthUnpaid,
  }) async {
    return allocatedAccountSuccessRes;
  }
}

class MockAllocatedAccountFailure extends Mock implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? calendarDate,
    String? searchText,
    bool? globalSearch,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? isLastCurrentMonthUnpaid,
  }) async {
    return allocatedAccountFailureRes;
  }
}

class MockAllocatedAccountSyncDBSourceImpl extends Mock
    implements AllocatedAccountSyncDBSourceImpl {
  MockAllocatedAccountSyncDBSourceImpl({required int buildNumber});
}

class MockMyCalendarBloc extends Mock implements MyCalendarBloc {
  MockMyCalendarBloc();
}

class MockNetworkConnectivityInfoNotConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return false;
  }
}

class MockNetworkConnectivityInfoConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

class MockAllocatedAccountsDbSource extends Mock
    implements AllocatedAccountsDbDataSource {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {}

class MockMyCalendarActions extends Mock implements MyCalendarScreenActions {
  @override
  void onBackButtonTap() {}

  @override
  void callAllocatedAccountApiEvent(BuildContext context,
      {DateTime? startDate, DateTime? endDate}) {}

  @override
  void onTapCalendarFormat(
      BuildContext context, CalendarFormat calendarFormat) {}
}

class MockDio extends Mock implements Dio {}
