import "dart:convert";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/user/user_account_database_connector.dart";
import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/user/data/datasource/remote/user_info_api.dart";
import "package:fos_collection/features/common/user/data/models/user_info_response_model.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/my_calendar/data/datasource/week_view_calendar_api.dart";
import "package:fos_collection/features/my_calendar/data/model/week_view_calendar_res_model.dart";
import "package:fos_collection/features/my_calendar/presentation/bloc/my_calendar_bloc.dart";
import "package:fos_collection/features/my_calendar/presentation/ui/my_calendar_screen_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "package:table_calendar/table_calendar.dart";

final allocatedAccountsSuccess = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","isPTP": true,"overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":""},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":true,"accountStatus":"NPC","allocatedUser":true,"firstName":"RAJENDRA KUMAR SHARMA","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":false,"accountStatus":"HBC","allocatedUser":true,"firstName":"DINESH KUMAR","lastName":"SHARMA","isPtp": true,"isFollowup": false,"isCycleDue": false}]}}''');

final allocatedAccountsNoData = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","isPTP": false,"overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":""},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":true,"accountStatus":"NPC","allocatedUser":true,"firstName":"RAJENDRA KUMAR SHARMA","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":false,"accountStatus":"HBC","allocatedUser":true,"firstName":"DINESH KUMAR","lastName":"SHARMA","isPtp": true,"isFollowup": false,"isCycleDue": false}]}}''');

final allocatedAccountsResponseMultipleContact = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","isPTP": true,"overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":"SHEKH MULTAN","contactNumber":[{"primaryBorrowerContactNumberId":3,"primaryBorrowerContactNumberType":"PRIMARYMOBILENO","contactNumber":"1234567890","invalidContactNumber":false},{"primaryBorrowerContactNumberId":4,"primaryBorrowerContactNumberType":"ALTERNATEMOBILENO","contactNumber":"1234567890","invalidContactNumber":false}]},{"loanAccountNumber":"96457001","isPTP": true,"overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":"","contactNumber":[{"primaryBorrowerContactNumberId":3,"primaryBorrowerContactNumberType":"PRIMARYMOBILENO","contactNumber":"1234567890","invalidContactNumber":false},{"primaryBorrowerContactNumberId":4,"primaryBorrowerContactNumberType":"ALTERNATEMOBILENO","contactNumber":"1234567890","invalidContactNumber":false}]}]}}''');

final allocatedAccountfailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":[""]}}''');

final calendarActivitiesSuccess = json.decode('''{"status":"success","data":[{
            "date": "2024-02-06",
            "ptpCount": 1,
            "followupCount": 0,
            "cycleCount": 0,
            "total": 1
        },
        {
            "date": "2024-02-10",
            "ptpCount": 23,
            "followupCount": 22,
            "cycleCount": 85,
            "total": 130
        }]}''');

final calendarNoActivitiesSuccess =
    json.decode('''{"status":"success","data":[]}''');

final calendarActivitiesFailure =
    json.decode('''{"status":"failure","data":[]}''');

WeekViewCalendarRespModel activitiesCalendarRespModel =
    WeekViewCalendarRespModel.fromJson(calendarActivitiesSuccess);

WeekViewCalendarRespModel activitiesNotFoundRespModel =
    WeekViewCalendarRespModel.fromJson(calendarNoActivitiesSuccess);

WeekViewCalendarRespModel activitiesFailureRes =
    WeekViewCalendarRespModel.fromJson(calendarActivitiesFailure);

AllocatedAccountRespModel allocatedAccountSuccessRes =
    AllocatedAccountRespModel.fromJson(allocatedAccountsSuccess);

AllocatedAccountRespModel allocatedAccountSuccessResMultipleContacts =
    AllocatedAccountRespModel.fromJson(
        allocatedAccountsResponseMultipleContact);

AllocatedAccountRespModel allocatedAccountSuccessNoData =
    AllocatedAccountRespModel.fromJson(allocatedAccountsNoData);

AllocatedAccountRespModel allocatedAccountFailureRes =
    AllocatedAccountRespModel.fromJson(allocatedAccountfailureResponse);

class MockOnlineCallRepository extends Mock implements OnlineCallRepository {}

class MockCallStatusRepository extends Mock implements CallStatusRepository {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {
  @override
  Future<UserInfoEntity> getUserInfo() {
    return Future.value(
        UserInfoEntity(userAccessType: UserAccessType.abmOrACM, reporteesList: [
      Reportee(userName: "Test", sapCode: "1000005597"),
      Reportee(userName: "Test1", sapCode: "1000005597")
    ]));
  }
}

class MockAllocatedAccountApiNoData extends Mock
    implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    String? userDateId,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? filterByFE,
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
    bool? is3BrokenPTP,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? supervisorReferred,
  }) async {
    return allocatedAccountSuccessNoData;
  }
}

class MockAllocatedAccountApiContacts extends Mock
    implements AllocatedAccountApi {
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
    String? filterByFE,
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
    bool? is3BrokenPTP,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? userDateId,
    String? supervisorReferred,
  }) async {
    return allocatedAccountSuccessResMultipleContacts;
  }
}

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
    String? filterByFE,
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
    bool? is3BrokenPTP,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? userDateId,
    String? supervisorReferred,
  }) async {
    return allocatedAccountSuccessRes;
  }
}

class MockUserInfoApi extends Mock implements UserInfoApi {
  MockUserInfoApi(MockDio mockDio);
}

class MockUserInfoDataDBSource extends Mock
    implements UserAccountDatabaseConnector {}

class MockNetWorkConnectivity extends Mock implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockMyCalendarApiNoData extends Mock implements WeekViewCalendarApi {
  @override
  Future<WeekViewCalendarRespModel> fetchCalendarWeekView(
      String? userDateId, String? startDate, String? endDate) async {
    return activitiesNotFoundRespModel;
  }
}

class MockMyCalendarApiFailure extends Mock implements WeekViewCalendarApi {
  @override
  Future<WeekViewCalendarRespModel> fetchCalendarWeekView(
      String? startDate, String? endDate, String? userDateId) async {
    return calendarActivitiesFailure;
  }
}

class MockWeekViewCalendarApi extends Mock implements WeekViewCalendarApi {
  @override
  Future<WeekViewCalendarRespModel> fetchCalendarWeekView(
      String? userDateId, String? startDate, String? endDate) async {
    return activitiesCalendarRespModel;
  }
}

class MockAllocatedAccountFailure extends Mock implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    String? userDateId,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? filterByFE,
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
    bool? is3BrokenPTP,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? supervisorReferred,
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

  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

class MockAllocatedAccountsDbSource extends Mock
    implements AllocatedAccountsDbDataSource {
  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP}) {
    return [
      AllocatedAccountDB(
        "123",
        DateTime.now(),
        paymentHistoryDataDB: PaymentHistoryDataDB("123", paymentHistory: [
          PaymentHistoryDB(ObjectId(), receiptNo: "12"),
        ]),
      ),
    ];
  }
}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {
  @override
  List<AllocatedAccountDB> getAllocatedAccounts(String query,
      [List<Object?> args = const []]) {
    return [
      AllocatedAccountDB(
        "",
        DateTime.now(),
        // linkedLoanCount: 1,
        paymentHistoryDataDB: PaymentHistoryDataDB("123", paymentHistory: [
          PaymentHistoryDB(ObjectId(), receiptNo: "12"),
        ]),
      ),
    ];
  }

  @override
  int getLinkedLoanCountFromAllocatedAccountDB(String hpaNo, String clusterId) {
    return 1;
  }

  @override
  List<AllocatedAccountDB> getAllocatedAccountsForCalenderDate(
      DateTime calendarDate) {
    return [
      AllocatedAccountDB(
        "",
        DateTime.now(),
        linkedLoanCount: 1,
        paymentHistoryDataDB: PaymentHistoryDataDB("123", paymentHistory: [
          PaymentHistoryDB(ObjectId(), receiptNo: "12"),
        ]),
      ),
    ];
  }
}

class MockMyCalendarActions extends Mock implements MyCalendarScreenActions {
  @override
  void onBackButtonTap() {}

  @override
  void navigateToRecordPTP(String hpaNumber) {}

  @override
  void callActivitiesCalendarApiEvent(BuildContext context,
      {DateTime? startDate, DateTime? endDate}) {}

  @override
  void onChangeCalendarFormat(
      {required BuildContext context,
      CalendarFormat? currentCalendarFormat,
      CalendarFormat? toggleCalendarformat,
      bool? isToggle,
      CalendarActivityType? calendarActivityType,
      DateTime? dateSelected}) {}
}

class MockDio extends Mock implements Dio {}

final onlineCallResponse = json.decode(
    '''{"status":"success","data":{"message":"Call successfully placed","status":"success","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":[""]}}''');

final callStatusResponse = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"COMPLETED","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

final callStatusResponseNotConnected = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"Not Connected","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

class MockOnlineCallApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(onlineCallResponse);
    return Future.value(value);
  }
}

final allocatedAccountsResponse = json.decode('''{
  "status": "success",
  "data": {
    "totalCount": 24,
    "allocatedAccounts": [
      {
        "loanAccountNumber": "96457",
        "isPTP": true,
        "overdueDemand": 40004000,
        "currentDemand": 8590,
        "riskRating": "medium",
        "dueDate": "02 Dec 2018",
        "openingDPD": "65",
        "currentDPD": "23",
        "lastEMIDate": "15 Jul 2023",
        "isCCReferred": false,
        "accountStatus": "PD",
        "allocatedUser": true,
        "firstName": "ANWAR   ALAM",
        "middleName": "SHEKH MULTAN",
        "contactNumber": [
          {
            "primaryBorrowerContactNumberId": 33,
            "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
            "contactNumber": "7025940353",
            "isMobileNo": true,
            "isMainContact": null,
            "createdDt": null,
            "updatedDt": null,
            "invalidContactNumber": false
          }
        ]
      },
      {
        "loanAccountNumber": "96457001",
        "isPtp": true,
        "overdueDemand": 40004000,
        "currentDemand": 8590,
        "riskRating": "medium",
        "dueDate": "02 Dec 2018",
        "openingDPD": "65",
        "currentDPD": "23",
        "lastEMIDate": "15 Jul 2023",
        "isCCReferred": false,
        "accountStatus": "BD",
        "allocatedUser": true,
        "firstName": "ANWAR ALAM",
        "middleName": "",
        "lastName": "",
        "contactNumber": [
          {
            "primaryBorrowerContactNumberId": 33,
            "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
            "contactNumber": "7025940353",
            "isMobileNo": true,
            "isMainContact": null,
            "createdDt": null,
            "updatedDt": null,
            "invalidContactNumber": false
          }
        ]
      }
    ]
  }
}''');

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockAllocatedAccountSuccessApi extends Mock
    implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    String? calendarDate,
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? filterByFE,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? is3BrokenPTP,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? supervisorReferred,
    String? userDateId,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(allocatedAccountsResponse);
    return Future.value(value);
  }
}

class MockOnlineCallFailureApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockCallStatusCompletedApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final CallStatusResponseModel response = CallStatusResponseModel(
        status: "success",
        data: CallStatusDetailsResponseModel(
            callId: "123456", message: "test", status: "COMPLETED"));

    return Future.value(response);
  }
}

class MockCallStatusApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final value = CallStatusResponseModel.fromJson(callStatusResponse);
    return Future.value(value);
  }
}

class MockCallStatusApiNotConnected extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final value =
        CallStatusResponseModel.fromJson(callStatusResponseNotConnected);
    return Future.value(value);
  }
}

class MockCallStatusFailureApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final value = CallStatusResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockAllocatedAccountsWithContactListDbSource extends Mock
    implements AllocatedAccountsDbDataSource {
  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP}) {
    return [
      AllocatedAccountDB("1234567", DateTime.now(),
          accountStatus: "SBC",
          contactNumberDBList: [
            ContactNumberListDB(ObjectId(),
                primaryBorrowerContactNumberId: 4215,
                primaryBorrowerContactNumberType: "PRIMARYMOBILENO",
                contactNumber: "9619803979",
                invalidContactNumber: false,
                isMobileNo: false),
            ContactNumberListDB(ObjectId(),
                primaryBorrowerContactNumberId: 4216,
                primaryBorrowerContactNumberType: "PRIMARYMOBILENO",
                contactNumber: "9619803979",
                invalidContactNumber: false,
                isMobileNo: false)
          ])
    ];
  }
}

class MockCallStatusStartedApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final CallStatusResponseModel response = CallStatusResponseModel(
        status: "success",
        data: CallStatusDetailsResponseModel(
            callId: "123456", message: "test", status: "STARTED"));
    return Future.value(response);
  }
}

class MockAllocatedAccountRepository extends Mock
    implements AllocatedAccountsRepository {
  @override
  AllocatedAccountEntity? fetchAccountForSelectedHPA(String? hpaNumber) {
    return null;
  }
}

class MockAllocatedAccountSuccessApiWithMultipleContacts extends Mock
    implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    String? calendarDate,
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? filterByFE,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? is3BrokenPTP,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? supervisorReferred,
    String? userDateId,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(
        allocatedAccountsResponseMultipleContact);
    return Future.value(value);
  }
}
