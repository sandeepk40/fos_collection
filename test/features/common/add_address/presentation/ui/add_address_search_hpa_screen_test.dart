import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/add_address/add_address_widget_keys.dart";
import "package:fos_collection/features/common/add_address/presentation/bloc/add_address_search_hpa_bloc.dart";
import "package:fos_collection/features/common/add_address/presentation/ui/add_address_screen.dart";
import "package:fos_collection/features/common/add_address/presentation/ui/add_address_search_hpa_screen.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:mocktail/mocktail.dart";

import "../../../testable_widget_wrapper.dart";
import "../../mock_data/mock_add_address_search_datasource.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void checkNetwork() {
  MethodChannel("dev.fluttercommunity.plus/connectivity")
      .setMockMethodCallHandler((MethodCall methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });

  MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo")
      .setMockMethodCallHandler((MethodCall methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    checkNetwork();
  });

  testWidgets("Add Address Search Screen Initial Launch",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();

    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityAddressSearch(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityAddressSearch(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final AddAddressSearchHpaBloc addAddressBloc = AddAddressSearchHpaBloc(
        allocatedAccountsRepository: accountsRepositoryImpl,
        userInfoRepository: userInfoRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressSearchHpaBloc>(
        create: (_) => addAddressBloc,
        child: AddAddressSearchHpaView(
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Add Address Search Hpa Number", (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();

    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityAddressSearch(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityAddressSearch(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final AddAddressSearchHpaBloc addAddressBloc = AddAddressSearchHpaBloc(
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        userInfoRepository: userInfoRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressSearchHpaBloc>(
        create: (_) => addAddressBloc,
        child: AddAddressSearchHpaView(
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(HpaNumberSearchEvent(
        allocatedAccountsReqEntity:
            AllocatedAccountsReqEntity(searchText: "123456")));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Add Address Search Screen No Data Found",
      (WidgetTester tester) async {
    final MockAllocatedAccountApiNoDataFound
        mockAllocatedAccountApiNoDataFound =
        MockAllocatedAccountApiNoDataFound();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();

    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityAddressSearch(),
            allocatedAccountApi: mockAllocatedAccountApiNoDataFound,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityAddressSearch(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final AddAddressSearchHpaBloc addAddressBloc = AddAddressSearchHpaBloc(
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        userInfoRepository: userInfoRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressSearchHpaBloc>(
        create: (_) => addAddressBloc,
        child: AddAddressSearchHpaView(
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(HpaNumberSearchEvent(
        allocatedAccountsReqEntity:
            AllocatedAccountsReqEntity(searchText: "123456")));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(AddAddressWidgetKeys.noDataFound), findsOneWidget);
  });

  testWidgets("Add Address Search Screen Api Failure",
      (WidgetTester tester) async {
    final MockAllocatedAccountApiFailure mockAllocatedAccountApiFailure =
        MockAllocatedAccountApiFailure();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();

    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityAddressSearch(),
            allocatedAccountApi: mockAllocatedAccountApiFailure,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityAddressSearch(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final AddAddressSearchHpaBloc addAddressBloc = AddAddressSearchHpaBloc(
        allocatedAccountsRepository: MockAllocatedAccountsRepositoryFailure(),
        userInfoRepository: userInfoRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressSearchHpaBloc>(
        create: (_) => addAddressBloc,
        child: AddAddressSearchHpaView(
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(HpaNumberSearchEvent(
        allocatedAccountsReqEntity:
            AllocatedAccountsReqEntity(searchText: "123456")));
    expect(find.byKey(AddAddressWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Hpa Search Success Succes", (WidgetTester tester) async {
    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityAddressSearch(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final AddAddressSearchHpaBloc addAddressBloc = AddAddressSearchHpaBloc(
        allocatedAccountsRepository: MockAllocatedAccountsRepositorySuccess(),
        userInfoRepository: userInfoRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressSearchHpaBloc>(
        create: (_) => addAddressBloc,
        child: AddAddressSearchHpaView(
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    addAddressBloc.add(HpaNumberSearchEvent(
        allocatedAccountsReqEntity:
            AllocatedAccountsReqEntity(searchText: "123456")));
  });

  testWidgets("On Press Back Button", (WidgetTester tester) async {
    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityAddressSearch(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final AddAddressSearchHpaBloc addAddressBloc = AddAddressSearchHpaBloc(
        allocatedAccountsRepository: MockAllocatedAccountsRepositorySuccess(),
        userInfoRepository: userInfoRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddAddressSearchHpaBloc>(
        create: (_) => addAddressBloc,
        child: AddAddressSearchHpaView(
          addAddressScreenActions: MockAddAddressScreenActions(),
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final backIcon = find.byIcon(FOSIcons.back_icon).first;
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });
}
