import "dart:convert";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:database/collection/data_sync/allocated_accounts_filters_db_datasource.dart";
import "package:fos_collection/features/accounts/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:database/collection/data_sync/tables/allocated_accounts_filters_db.dart";
import "package:fos_collection/features/accounts/account_filter/data/model/allocated_accounts_filters_response_model.dart";
import 'package:fos_collection/core/components/filter/domain/category_entity.dart';
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

import "../../testable_widget_wrapper.dart";

final allocatedAccountsResponse1 = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":""},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":true,"accountStatus":"NPC","allocatedUser":true,"firstName":"RAJENDRA KUMAR SHARMA","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":false,"accountStatus":"HBC","allocatedUser":true,"firstName":"DINESH KUMAR","lastName":"SHARMA"}]}}''');
final allocatedAccountsResponse = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":"SHEKH MULTAN"},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":""}]}}''');
final allocatedAccountsSearchResponse = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"SHEKH MULTAN"}]}}''');

final allocatedAccountsSearchNoDataResponse = json.decode(
    '''{"status": "success", "data": {"totalCount": null, "allocatedAccounts": null}}''');

final filterMasterResponse = json.decode(
    '''{"status":"success","data":{"filterData":[{"Type":"CollectionStatus","values":["NewAllocations","OpenPTP","BrokenPTP","FollowUp","NPAbyDefinition(NBD)","FullyPaid","PartiallyPaid","Unpaidforthismonth","Last2monthsnomovement","Last3monthsnomovement","SupervisorVisitNeeded","CCReferred"],"TypeDisplayName":"CollectionStatus","multiSelect":true,"DisplayOrder":1},{"Type":"Ageing","values":["0","1","2","3","4-12","13-18","18+"],"TypeDisplayName":"Ageing","multiSelect":true,"DisplayOrder":2},{"Type":"Rollrate","values":["Forwardflow","Rollback","Normalflow","Stabilized"],"TypeDisplayName":"RollRate","multiSelect":true,"DisplayOrder":3},{"Type":"Actions","values":["Pre-Approvedsettlementoffer","Settlementapproved","Legalinitiated","NACHActive","NonStarter","30+6MonthonBook","AFC"],"TypeDisplayName":"Actions","multiSelect":true,"DisplayOrder":4},{"Type":"frequencyOfPayments","values":["Monthly","Quarterly","Half-yearly"],"TypeDisplayName":"Frequencyofpayments","multiSelect":true,"DisplayOrder":5},{"Type":"RiskRating","values":["VeryHigh","High","Medium","Low","VeryLow"],"TypeDisplayName":"RiskRating","multiSelect":true,"DisplayOrder":6},{"Type":"sortBy","values":["Duedate(Ascending)","Dueday(Ascending)","Ageing(Hightolow)","TotalOverdueAmount(Hightolow)"],"TypeDisplayName":"Sortby","multiSelect":false,"DisplayOrder":7}]}}''');

final allocatedAccountsNoResponse = json.decode(
    '''{"status":"success","data":{"totalCount":null,"allocatedAccounts":null}}''');

final allocatedAccountsResponseMultipleContact = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":"SHEKH MULTAN","contactNumber":[{"primaryBorrowerContactNumberId":3,"primaryBorrowerContactNumberType":"PRIMARYMOBILENO","contactNumber":"1234567890","invalidContactNumber":false},{"primaryBorrowerContactNumberId":4,"primaryBorrowerContactNumberType":"ALTERNATEMOBILENO","contactNumber":"1234567890","invalidContactNumber":false}]},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":"","contactNumber":[{"primaryBorrowerContactNumberId":3,"primaryBorrowerContactNumberType":"PRIMARYMOBILENO","contactNumber":"1234567890","invalidContactNumber":false},{"primaryBorrowerContactNumberId":4,"primaryBorrowerContactNumberType":"ALTERNATEMOBILENO","contactNumber":"1234567890","invalidContactNumber":false}]}]}}''');

final allocatedAccountResponseSingleContact = json.decode('''
    {
  "status": "success",
  "data": {
    "totalCount": 24,
    "allocatedAccounts": [
      {
        "loanAccountNumber": "96457",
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
            "primaryBorrowerContactNumberId": 3,
            "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
            "contactNumber": "1234567890",
            "invalidContactNumber": false
          }
        ]
      },
      {
        "loanAccountNumber": "96457001",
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
            "primaryBorrowerContactNumberId": 3,
            "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
            "contactNumber": "1234567890",
            "invalidContactNumber": false
          }
        ]
      }
    ]
  }
}
    ''');

final onlineCallResponse = json.decode(
    '''{"status":"success","data":{"message":"Call successfully placed","status":"success","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

final callStatusResponse = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"COMPLETED","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');
final callStatusResponseNotConnected = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"Not Connected","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":[""]}}''');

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

class MockOnlineCallFailureApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockOnlineCallApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(onlineCallResponse);
    return Future.value(value);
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

class MockAllocatedAccountSuccessApiWithSingleContact extends Mock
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
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? filterByFE,
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? supervisorReferred,
    String? userDateId,
    bool? is3BrokenPTP,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(
        allocatedAccountResponseSingleContact);
    return Future.value(value);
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

class MockAllocatedAccountNoSearchResponseApi extends Mock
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
    final value = AllocatedAccountRespModel.fromJson(
        allocatedAccountsSearchNoDataResponse!);
    return Future.value(value);
  }
}

class MockAllocatedAccountSearchResponseApi extends Mock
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
    final value =
        AllocatedAccountRespModel.fromJson(allocatedAccountsSearchResponse!);
    return Future.value(value);
  }
}

class MockAllocatedAccountsFiltersRemoteDataSource extends Mock
    implements AllocatedAccountsFiltersRemoteDataSource {
  @override
  Future<List<CategoryEntity>> fetchFilterMap() async {
    List<CategoryEntity> mainFilterList = <CategoryEntity>[];
    AllocatedAccountsFiltersResponseModel.fromJson(filterMasterResponse)
        .filterData
        ?.forEach((element) {
      List<SubCategoryEntity> subCategories = <SubCategoryEntity>[];
      if (element.values?.isNotEmpty ?? true) {
        element.values?.forEach((filterOptions) {
          subCategories.add(SubCategoryEntity(name: filterOptions));
        });
        if (element.type?.isNotEmpty ?? true) {
          bool multiSelect = element.multiSelect ?? true;
          int viewType = 0;
          if (!multiSelect) {
            viewType = 2;
          }
          mainFilterList.add(CategoryEntity(
              name: element.typeDisplayName ?? "",
              type: element.type ?? "",
              subCategories: subCategories,
              order: element.displayOrder ?? 0,
              viewType: viewType));
        }
      }
    });
    mainFilterList.sort((a, b) => a.order.compareTo(b.order));
    return mainFilterList;
  }
}

class MockNetworkConnectivityInfo extends Mock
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

class MockAllocatedAccountsDbSource extends Mock
    implements AllocatedAccountsDbDataSource {
  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP}) {
    return [
      AllocatedAccountDB("1234567", DateTime.now(),
          accountStatus: "SBC",
          contactNumberDBList: [
            ContactNumberListDB(3,
                primaryBorrowerContactNumberType: "PRIMARYMOBILENO",
                contactNumber: "1234567890",
                invalidContactNumber: false)
          ])
    ];
  }
}

class MockAllocatedAccountsDbSourceWithContractStatus extends Mock
    implements AllocatedAccountsDbDataSource {
  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP}) {
    return [
      AllocatedAccountDB("1234567", DateTime.now(),
          accountStatus: "SBC", contractStatus: kDL, repoStatus: "R")
    ];
  }
}

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

class MockAllocatedAccountsFiltersDbDataSource extends Mock
    implements AllocatedAccountsFiltersDbDataSource {
  @override
  List<AllocatedAccountsFilterDB> fetchFilters() {
    List<AllocatedAccountsFilterDB> masterFilterList = [];
    // List<CategoryEntity> mainFilterList = <CategoryEntity>[];
    // AllocatedAccountsFiltersResponseModel.fromJson(filterMasterResponse)
    //     .accountFilterData
    //     ?.filterData
    //     ?.forEach((element) {
    //   List<SubCategoryEntity> subCategories = <SubCategoryEntity>[];
    //   if (element.values?.isNotEmpty ?? true) {
    //     element.values?.forEach((filterOptions) {
    //       subCategories.add(SubCategoryEntity(name: filterOptions));
    //     });
    //     if (element.type?.isNotEmpty ?? true) {
    //       bool multiSelect = element.multiSelect ?? true;
    //       int viewType = 0;
    //       if (!multiSelect) {
    //         viewType = 2;
    //       }
    //       mainFilterList.add(CategoryEntity(
    //           name: element.typeDisplayName ?? "",
    //           type: element.type ?? "",
    //           subCategories: subCategories,
    //           order: element.displayOrder ?? 0,
    //           viewType: viewType));
    //     }
    //   }
    // });
    // mainFilterList.sort((a, b) => a.order.compareTo(b.order));

    masterFilterList.add(AllocatedAccountsFilterDB(
        "CollectionStatus", "Collection Status", true, 1,
        values: [
          "New Allocations",
          "Open PTP",
          "Broken PTP",
          "Follow Up",
          "NPA by Definition (NBD)",
          "Fully Paid",
          "Partially Paid",
          "Unpaid for this month"
        ]));
    masterFilterList.add(AllocatedAccountsFilterDB("Ageing", "Ageing", true, 2,
        values: ["0", "1", "2", "3", "4-12", "13-18", "18+"]));
    masterFilterList.add(AllocatedAccountsFilterDB(
        "Rollrate", "Rollrate", true, 3,
        values: ["Forwardflow", "Rollback", "Normalflow", "Stabilized"]));
    masterFilterList
        .add(AllocatedAccountsFilterDB("Actions", "Actions", true, 4, values: [
      "Pre-Approvedsettlementoffer",
      "Settlementapproved",
      "Legalinitiated",
      "NACHActive",
      "NonStarter",
      "30+6MonthonBook",
      "AFC"
    ]));
    masterFilterList.add(AllocatedAccountsFilterDB(
        "RiskRating", "RiskRating", true, 5,
        values: ["VeryHigh", "High", "Medium", "Low", "VeryLow"]));
    masterFilterList
        .add(AllocatedAccountsFilterDB("sortBy", "Sortby", false, 6, values: [
      "Duedate(Ascending)",
      "Dueday(Ascending)",
      "Ageing(Hightolow)",
      "TotalOverdueAmount(Hightolow)"
    ]));
    return masterFilterList;
  }
}

class MockAllocatedAccountNoResponseApi extends Mock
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
    final value =
        AllocatedAccountRespModel.fromJson(allocatedAccountsNoResponse.data!);
    return Future.value(value);
  }
}

class MockAllocatedAccountsActions extends Mock
    implements AllocatedAccountsActions {
  @override
  Future<void> onCardTap(
      {required String loanAccountNumber,
      List<ContactNumberEntity>? contactNumberList,
      List<AddressEntity>? contactAddressList,
      String? userName,
      String? customerEmail,
      bool? legalInitiated}) async {
    //return nothing
  }

  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    //return nothing
  }

  @override
  Future<void> navigateToRecordPTP(String hpaNumber) async {
    //return nothing
  }
}
