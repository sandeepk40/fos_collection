import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:dls/widgets/filter/domain/filter_category_entity.dart";
import "package:dls/widgets/filter/domain/search_filter_entity.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter/widgets.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/accounts/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/customer_search_drop_down_widget.dart";
import "package:fos_collection/features/accounts/focus_allocated_accounts/data/datasource/remote/focus_allocated_account_api.dart";
import "package:fos_collection/features/accounts/focus_allocated_accounts/data/repository_imp/focus_allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/accounts/focus_allocated_accounts/domain/repositories/focus_allocated_accounts_repository.dart";
import "package:fos_collection/features/accounts/focus_allocated_accounts/presentation/bloc/focus_allocated_accounts_bloc.dart";
import "package:fos_collection/features/accounts/focus_allocated_accounts/presentation/ui/focus_allocated_accounts_screen.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../common/account/mock_data/mock_allocated_accounts_remote_data_source.dart";
import "../common/cloud_telephony/bloc/cloud_telephony_bloc_test.dart";
import "../common/testable_widget_wrapper.dart";
import "../data_sync/inbound/data/repository_impl/allocated_accountsync_repository_impl_test.dart";

class MockAllocatedAccountsFiltersRepository extends Mock
    implements AllocatedAccountsFiltersRepository {
  @override
  Future<List<CategoryEntity>> fetchFilterData() {
    return Future.value([
      CategoryEntity(
          name: "name",
          type: "CollectionStatus",
          subCategories: [SubCategoryEntity(name: "CollectionStatus")],
          viewType: 0,
          order: 1)
    ]);
  }
}

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

class MockFocusAllocatedAccountsRepository extends Mock
    implements FocusAllocatedAccountsRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockOnlineCallRepository extends Mock implements OnlineCallRepository {}

class MockCallStatusRepository extends Mock implements CallStatusRepository {}

class MockAllocatedAccountSuccessApiWithSingleContact extends Mock
    implements FocusAllocatedAccountApi {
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
    String? focusFlag,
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
    final value = AllocatedAccountRespModel.fromJson({
      "status": "success",
      "data": {
        "totalCount": 2,
        "focusFlags": ["OFFUS", "Kunal", "EWS", "Felix", "Aviraj"],
        "allocatedAccounts": [
          {
            "firstName": "HANSRAJ SINGH",
            "entityName": "HANSRAJ SINGH",
            "isIndivdual": true,
            "clusterId": "60000332779",
            "loanAccountNumber": "001000000010",
            "overdueDemand": 664,
            "currentDemand": 0,
            "dueDate": "01 May 2024",
            "openingDPD": "90",
            "currentDPD": "97",
            "openingAgeing": 3,
            "currentAgeing": 4,
            "isCCReferred": false,
            "accountStatus": "NPC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "customerEmail": "Prachi.Sisodia@in.ey.com",
            "branchCode": "MER",
            "aum": 8279,
            "is3BrokenPTP": true,
            "focusFlag": "EWS",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 2,
                "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
                "contactNumber": "7025940353",
                "isMobileNo": true,
                "isMainContact": null,
                "createdDt": null,
                "updatedDt": null,
                "isUnverified": null,
                "invalidContactNumber": false
              }
            ]
          },
          {
            "firstName": "HANSRAJ SINGH",
            "entityName": "HANSRAJ SINGH",
            "isIndivdual": true,
            "clusterId": "60000332779",
            "loanAccountNumber": "001000000008",
            "overdueDemand": 332,
            "currentDemand": 0,
            "dueDate": "01 May 2024",
            "openingDPD": "30",
            "currentDPD": "37",
            "openingAgeing": 1,
            "currentAgeing": 2,
            "isCCReferred": false,
            "accountStatus": "HBC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "customerEmail": "Prachi.Sisodia@in.ey.com",
            "branchCode": "MER",
            "aum": 7947,
            "focusFlag": "EWS",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 1,
                "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
                "contactNumber": "9461477447",
                "isMobileNo": true,
                "isMainContact": null,
                "createdDt": null,
                "updatedDt": null,
                "isUnverified": null,
                "invalidContactNumber": false
              },
              {
                "primaryBorrowerContactNumberId": 29,
                "primaryBorrowerContactNumberType": "Alternate contact 1",
                "contactNumber": "9082188644",
                "isMobileNo": true,
                "isMainContact": null,
                "createdDt": null,
                "updatedDt": null,
                "isUnverified": true,
                "invalidContactNumber": false
              },
              {
                "primaryBorrowerContactNumberId": 253,
                "primaryBorrowerContactNumberType": "Mobile number 1",
                "contactNumber": "9869696969",
                "isMobileNo": true,
                "isMainContact": null,
                "createdDt": null,
                "updatedDt": null,
                "isUnverified": true,
                "invalidContactNumber": false
              }
            ]
          }
        ]
      }
    });
    return Future.value(value);
  }
}

class MockSystemStatusManagerData extends Mock
    implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [];
  }

  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }
}

void main() {
  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusApi()),
      allocatedAccountsRepository: MockAllocatedAccountsRepository());

  void locationPluginMethod() {
    final geolocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(geolocatorChannel, (methodCall) async {
      if (methodCall.method == "getCurrentPosition") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void checkNetwork() {
    final connectivityChannel =
        MethodChannel("dev.fluttercommunity.plus/connectivity");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(connectivityChannel, (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    locationPluginMethod();
    checkNetwork();
  });

  testWidgets("Focus Customer Intital Screen setup",
      (WidgetTester tester) async {
    final FocusAllocatedAccountsRepositoryImpl
        focusAllocatedAccountsRepositoryImpl =
        FocusAllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                MockAllocatedAccountSuccessApiWithSingleContact());

    FocusAllocatedAccountsBloc focusAllocatedAccountsBloc =
        FocusAllocatedAccountsBloc(
            accountDetailsRepository: MockAccountDetailsRepository(),
            accountListingRepo: focusAllocatedAccountsRepositoryImpl,
            filterRepositoryRepo: MockAllocatedAccountsFiltersRepository(),
            onlineCallRepo: MockOnlineCallRepository(),
            connectivityInfo: MockNetworkConnectivityInfo(),
            callStatusRepository: MockCallStatusRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<FocusAllocatedAccountsBloc>(
            create: (_) => focusAllocatedAccountsBloc
              ..add(
                GetAllocatedAccountsEvent(),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AllocatedAccountsView(
            allocatedAccountsActions: MockAllocatedAccountsActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Focus Customer Search Local Allocations",
      (WidgetTester tester) async {
    final FocusAllocatedAccountsRepositoryImpl
        focusAllocatedAccountsRepositoryImpl =
        FocusAllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                MockAllocatedAccountSuccessApiWithSingleContact());

    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: MockAllocatedAccountSuccessApi(),
            dbSource: MockAllocatedAccountSyncDBSource(),
            accountListingDbDataSource: MockAllocatedAccountsDbSource());

    FocusAllocatedAccountsBloc focusAllocatedAccountsBloc =
        FocusAllocatedAccountsBloc(
            accountDetailsRepository: MockAccountDetailsRepository(),
            accountListingRepo: focusAllocatedAccountsRepositoryImpl,
            filterRepositoryRepo: MockAllocatedAccountsFiltersRepository(),
            onlineCallRepo: MockOnlineCallRepository(),
            connectivityInfo: MockNetworkConnectivityInfo(),
            callStatusRepository: MockCallStatusRepository());

    final AccountsSearchBloc accountsSearchBloc =
        AccountsSearchBloc(accountListingRepo: accountsRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<FocusAllocatedAccountsBloc>(
            create: (_) => focusAllocatedAccountsBloc
              ..add(
                GetAllocatedAccountsEvent(),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
          BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
        ],
        child: AllocatedAccountsView(
            allocatedAccountsActions: MockAllocatedAccountsActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final searchControl = find.byKey(AllocatedAccountsWidgetKeys.mainSearchKey);
    expect(searchControl, findsOneWidget);
    await tester.tap(searchControl);
    await tester.pumpAndSettle();
    final searchText =
        find.byKey(Key(AllocatedAccountsConstants.kSearchWidgetXIconKey));
    expect(searchText, findsOneWidget);
    await tester.enterText(find.byType(TextField), "12345");
    await tester.pumpAndSettle();
    final searchKey =
        find.byKey(Key(AllocatedAccountsConstants.kSearchWidgetSearchIconKey));
    expect(searchKey, findsOneWidget);
    await tester.tap(searchKey);
    await tester.pumpAndSettle();
    // //No Search result scenario
    // expect(
    //     find.byKey(AllocatedAccountsWidgetKeys.noDataFoundKey), findsOneWidget);
  });
}
