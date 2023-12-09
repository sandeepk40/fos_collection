import 'dart:convert';
import "package:fos_collection/features/account_filter/data/datasource/local/allocated_accounts_filters_db_datasource.dart";
import "package:fos_collection/features/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:fos_collection/features/account_filter/data/model/allocated_accounts_filters_db.dart";
import "package:fos_collection/features/account_filter/data/model/allocated_accounts_filters_response_model.dart";
import "package:fos_collection/features/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart";
import 'package:mocktail/mocktail.dart';
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

final allocatedAccountsResponse = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true}]}}''');

final allocatedAccountsSearchResponse = json.decode(
    '''{"status":"success","data":{"totalCount":24,"allocatedAccounts":[{"loanAccountNumber":"96457","overdueDemand":40004000,"currentDemand":8590,"riskRating":"medium","dueDate":"02 Dec 2018","openingDPD":"65","currentDPD":"23","lastEMIDate":"15 Jul 2023","isCCReferred":false,"accountStatus":"PD","allocatedUser":true}]}}''');

final allocatedAccountsSearchNoDataResponse = json.decode(
    '''{"status": "success", "data": {"totalCount": null, "allocatedAccounts": null}}''');

final filterMasterResponse = json.decode(
    '''{status: success, data: {filterData: [{Type: CollectionStatus, values: [New Allocations, Open PTP, Broken PTP, Follow Up, NPA by Definition (NBD), Fully Paid, Partially Paid, Unpaid for this month, Last 2 months no movement, Last 3 months no movement, Supervisor Visit Needed, CC Referred], TypeDisplayName: Collection Status, multiSelect: true, DisplayOrder: 1}, {Type: Ageing, values: [0, 1, 2, 3, 4-12, 13-18, 18+], TypeDisplayName: Ageing, multiSelect: true, DisplayOrder: 2}, {Type: Rollrate, values: [Forward flow, Rollback, Normal flow, Stabilized], TypeDisplayName: Roll Rate, multiSelect: true, DisplayOrder: 3}, {Type: Actions, values: [Pre-Approved settlement offer, Settlement approved, Legal initiated, NACH Active, Non Starter, 30+6 Month on Book, AFC], TypeDisplayName: Actions, multiSelect: true, DisplayOrder: 4}, {Type: frequencyOfPayments, values: [Monthly, Quarterly, Half-yearly], TypeDisplayName: Frequency of payments, multiSelect: true, DisplayOrder: 5}, {Type: RiskRating, values: [Very High, High, Medium, Low, Very Low], TypeDisplayName: Risk Rating, multiSelect: true, DisplayOrder: 6}, {Type: sortBy, values: [Due date (Ascending), Due day (Ascending), Ageing (High to low), Total Overdue Amount (High to low)], TypeDisplayName: Sort by, multiSelect: false, DisplayOrder: 7}]}}''');

final allocatedAccountsNoResponse = json.decode(
    '''{status: success, data: {totalCount: null, allocatedAccounts: null}}''');

class MockAllocatedAccountSuccessApi extends Mock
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
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
  }) async {
    final value =
        AllocatedAccountRespModel.fromJson(allocatedAccountsResponse);
    return Future.value(value);
  }
}

class MockAllocatedAccountNoSearchResponseApi extends Mock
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
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(
        allocatedAccountsSearchNoDataResponse.data!);
    return Future.value(value);
  }
}

class MockAllocatedAccountSearchResponseApi extends Mock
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
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(
        allocatedAccountsSearchResponse.data!);
    return Future.value(value);
  }
}

class MockAllocatedAccountsFiltersRemoteDataSource extends Mock
    implements AllocatedAccountsFiltersRemoteDataSource {
  @override
  Future<List<CategoryEntity>> fetchFilterMap() async {
    List<CategoryEntity> mainFilterList = <CategoryEntity>[];
    AllocatedAccountsFiltersResponseModel.fromJson(filterMasterResponse.data)
        .accountFilterData
        ?.filterData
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
  Future<bool> isConnected() async {
    return true;
  }
}

class MockAllocatedAccountsDbSource extends Mock
    implements AllocatedAccountsDbDataSource {}

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

class MockAllocatedAccountsFiltersDbDataSource extends Mock
    implements AllocatedAccountsFiltersDbDataSource {
  @override
  List<AllocatedAccountsFilterDB> fetchFilters() {
    List<AllocatedAccountsFilterDB> masterFilterList = [];
    List<CategoryEntity> mainFilterList = <CategoryEntity>[];
    // AllocatedAccountsFiltersResponseModel.fromJson(filterMasterResponse.data)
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
    return masterFilterList;
  }
}

class MockAllocatedAccountNoResponseApi extends Mock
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
    String? sortBy,
    String? sortOrder,
    String? searchText,
    bool? globalSearch,
  }) async {
    final value =
        AllocatedAccountRespModel.fromJson(allocatedAccountsNoResponse.data!);
    return Future.value(value);
  }
}
