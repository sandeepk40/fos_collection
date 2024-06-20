import "dart:convert";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/user/user_account_database_connector.dart";
import "package:dio/dio.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/common/add_address/presentation/ui/add_address_screen_actions.dart";
import "package:fos_collection/features/common/contacts_hpa_search/presentation/ui/contacts_hpa_serach_screen_actions.dart";
import "package:fos_collection/features/common/user/data/datasource/remote/user_info_api.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

import '../../../account_details/data/repository_imp/account_details_repository_impl_test.dart';

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

final allocatedAccountsSuccess = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","isPTP": true,"overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true,"firstName":"ANWAR   ALAM","middleName":""},{"loanAccountNumber":"96457001","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"BD","allocatedUser":true,"firstName":"ANWAR ALAM","middleName":"","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":true,"accountStatus":"NPC","allocatedUser":true,"firstName":"RAJENDRA KUMAR SHARMA","lastName":""},{"loanAccountNumber":"896457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"high","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"05 Mar 2023","isCCReferred":false,"accountStatus":"HBC","allocatedUser":true,"firstName":"DINESH KUMAR","lastName":"SHARMA","isPtp": true,"isFollowup": false,"isCycleDue": false}]}}''');

final allocatedAccountsNoData = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[]}}''');

final allocatedAccountfailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":[""]}}''');

AllocatedAccountRespModel allocatedAccountSuccessRes =
    AllocatedAccountRespModel.fromJson(allocatedAccountsSuccess);

AllocatedAccountRespModel allocatedAccountSuccessNoData =
    AllocatedAccountRespModel.fromJson(allocatedAccountsNoData);

AllocatedAccountRespModel allocatedAccountFailureRes =
    AllocatedAccountRespModel.fromJson(allocatedAccountfailureResponse);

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

class MockAllocatedAccountApiNoDataFound extends Mock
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
    return allocatedAccountSuccessNoData;
  }
}

class MockAllocatedAccountApiFailure extends Mock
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
    return allocatedAccountFailureRes;
  }
}

class MockAllocatedAccountsDbSource extends Mock
    implements AllocatedAccountsDbDataSource {
  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP}) {
    return [
      AllocatedAccountDB(
        "",
        DateTime.now(),
        paymentHistoryDataDB: PaymentHistoryDataDB("123", paymentHistory: [
          PaymentHistoryDB(ObjectId(), receiptNo: "12"),
        ]),
      ),
    ];
  }
}

class MockAllocatedAccountsRepositoryFailure extends Mock
    implements AllocatedAccountsRepository {
  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel) {
    return Future.value(
        Result.failure(ErrorResponse("404", ["No Service Available"])));
  }
}

class MockAllocatedAccountsRepositorySuccess extends Mock
    implements AllocatedAccountsRepository {
  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel) {
    return Future.value(Result.success(AllocatedAccountDataEntity([
      AllocatedAccountEntity(
        accountName: "Balram",
        loanAccountNumber: "LOREM123456354",
        amount: "10000",
        dDate: "23 Sep 2023",
        caseType: CaseType.pd,
        ccReferred: true,
        openingDPD: "10",
        currentDPD: "20",
        riskRatingColor: AllocatedAccountsUtils.getRiskType(
                AllocatedAccountsConstants.kVeryLowRisk)
            .riskTypeColor,
        riskRatingText: AllocatedAccountsUtils.getRiskType(
                AllocatedAccountsConstants.kVeryLowRisk)
            .riskTypeText,
      )
    ], 100)));
  }
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {
  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel) {
    return Future.value(Result.success(AllocatedAccountDataEntity([], 100)));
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
        paymentHistoryDataDB: PaymentHistoryDataDB("123", paymentHistory: [
          PaymentHistoryDB(ObjectId(), receiptNo: "12"),
        ]),
      ),
    ];
  }

  @override
  List<AllocatedAccountDB> getAllocatedAccountsForCalenderDate(
      DateTime calendarDate) {
    return [
      AllocatedAccountDB(
        "",
        DateTime.now(),
        paymentHistoryDataDB: PaymentHistoryDataDB("123", paymentHistory: [
          PaymentHistoryDB(ObjectId(), receiptNo: "12"),
        ]),
      ),
    ];
  }
}

class MockNetworkConnectivityAddressSearch extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockContactsHpaSearchScreenActions extends Mock
    implements ContactsHpaSearchScreenActions {
  @override
  Future<void> openRaiseTicketScreen() async {}

  @override
  Future<void> onBackButtonTap() async {}

  @override
  Future<void> openAddAddressScreen(
      List<AddressEntity>? addressEntity,
      List<ContactNumberEntity>? contactNumberList,
      String? hpaNumber,
      String? clusterId,
      String? email) async {}
}

class MockUserInfoDataDBSource extends Mock
    implements UserAccountDatabaseConnector {}

class MockUserInfoApi extends Mock implements UserInfoApi {
  MockUserInfoApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}
