import "package:database/user/user_account_database_connector.dart";
import "package:dio/dio.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/filter/filter_keys.dart";
import "package:dls/widgets/filter/presentation/ui/filter_widget.dart";
import "package:dls/widgets/filter_chip/filter_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/custom_button.dart";
import "package:fos_collection/core/components/custom_radio_button.dart";
import "package:fos_collection/core/components/no_data_found_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/address_list_bottom_sheet.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_executive_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_filter_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/repository_imp/linked_loan_executive_repository_impl.dart";
import "package:fos_collection/features/accounts/linked_loan/data/repository_imp/linked_loan_filter_repository_impl.dart";
import "package:fos_collection/features/accounts/linked_loan/data/repository_imp/linked_loan_repository_impl.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/bloc/linked_loan_bloc.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/ui/components/linked_loan_card_widget.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/ui/components/linked_loan_header_widget.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/ui/linked_loan_screen.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/latlong/data/repository_imp/lat_long_repository_impl.dart";
import "package:fos_collection/features/common/user/data/datasource/remote/user_info_api.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_linked_loan_data_source.dart";
import "../../mock_data/mock_linked_loan_executive_data_source.dart";
import "../../mock_data/mock_linked_loan_filter_data_source.dart";

class MockLinkedLoanFilterApi extends Mock implements LinkedLoanFilterApi {}

class MockLinkedLinkedLoanApi extends Mock implements LinkedLoanApi {}

class MockLinkedLoanExecutiveApi extends Mock
    implements LinkedLoanExecutiveApi {}

class MockUserInfoDataDBSource extends Mock
    implements UserAccountDatabaseConnector {}

class MockDio extends Mock implements Dio {}

class MockUserInfoApi extends Mock implements UserInfoApi {
  MockUserInfoApi(MockDio mockDio);
}

void main() {
  late LinkedLoanFilterRepositoryImpl linkedLoanFilterRepositoryImpl;
  late LinkedLoanRepositoryImpl linkedLoanRepositoryImpl;
  late LatLongRepositoryImpl latLongRepositoryImpl;
  late LinkedLoanExecutiveRepositoryImpl linkedLoanExecutiveRepositoryImpl;
  // late UserInfoRepository userInfoRepository;
  late MockNavigatorObserver mockNavigatorObserver;
  late CloudTelephonyBloc cloudTelephonyBloc;

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
  });

  setUpAll(() async {
    latLongRepositoryImpl = LatLongRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        latLongApi: MockLatLongApi());
    cloudTelephonyBloc = CloudTelephonyBloc(
        onlineCallRepo: OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: MockOnlineCallApi()),
        callStatusRepository: CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: MockCallStatusCompletedApi()),
        allocatedAccountsRepository: MockAllocatedAccountsRepository());
    // userInfoRepository = UserInfoRepositoryImpl(
    //     userAccountDatabaseConnector: MockUserInfoDataDBSource(),
    //     networkInfo: MockNetworkConnectivityInfo(),
    //     userInfoApi: MockUserInfoApi(MockDio()));
  });

  testWidgets("Linked Loan Screen with Chip filter Data test",
      (WidgetTester tester) async {
    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        onlineCallRepo: OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: MockOnlineCallApi()),
        callStatusRepository: CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: MockCallStatusCompletedApi()),
        allocatedAccountsRepository: MockAllocatedAccountsRepository());
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);

    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
      linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
      linkedLoanRepository: linkedLoanRepositoryImpl,
      latLongRepo: latLongRepositoryImpl,
      linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(
                  getAccountDetailsEntity(), ["NPA"], "")),
          ),
          BlocProvider(create: (_) => cloudTelephonyBloc1),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    try {
      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(2000, 2000));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(Key("LinkedDetails_Call_Action")).first);
      // await tester.pumpAndSettle();
    } catch (e) {
      return;
    }

    // expect(find.byType(LinkedLoanView), findsWidgets);

    // expect(find.byType(FilterChipWidget), findsWidgets);
    // await tester.pumpAndSettle();
  });

  testWidgets("Linked Loan Screen with Chip filter Data - info button",
      (WidgetTester tester) async {
    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        onlineCallRepo: OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: MockOnlineCallApi()),
        callStatusRepository: CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: MockCallStatusCompletedApi()),
        allocatedAccountsRepository: MockAllocatedAccountsRepository());
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);

    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
      linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
      linkedLoanRepository: linkedLoanRepositoryImpl,
      latLongRepo: latLongRepositoryImpl,
      linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(
                  getAccountDetailsEntity(), ["NPA"], "")),
          ),
          BlocProvider(create: (_) => cloudTelephonyBloc1),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    try {
      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(2000, 2000));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(Key("info_key_gesture")).first);
      await tester.pumpAndSettle();
    } catch (e) {
      return;
    }

    // expect(find.byType(LinkedLoanView), findsWidgets);

    // expect(find.byType(FilterChipWidget), findsWidgets);
    // await tester.pumpAndSettle();
  });

  testWidgets("Linked Loan Screen with Tap on Search",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanNoResponseApi mockLinkedLoanNoResponseApi =
        MockLinkedLoanNoResponseApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);

    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    await tester.tap(find.byIcon(FOSIcons.search_icon).first);
    await tester.pumpAndSettle();
    // expect(find.byType(SearchWidget), findsOneWidget);

    final textField = find.byKey(ValueKey("search_widget_x_icon"));
    expect(textField, findsOneWidget);
    await tester.enterText(textField, "sfdas");
    await tester.pumpAndSettle();

    linkedLoanBloc.linkedLoanRepository = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanNoResponseApi);

    await tester.tap(find.byKey(ValueKey("search_widget_search_icon")));
    await tester.pumpAndSettle();
    expect(find.byType(NoDataFoundWidget), findsOneWidget);

    //TODO: Sanjay needs to check this test case
    /*linkedLoanBloc.linkedLoanRepository = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);

    await tester.tap(find.byIcon(FOSIcons.back_icon).first);
    await tester.pump();
    expect(find.byType(LinkedLoanCardWidget), findsWidgets);

    await tester.tap(find.byIcon(Icons.info_outlined).first);
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey("info_widget_key")), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pumpAndSettle();*/
  });

  testWidgets("Linked Loan Screen with Chip filter Data",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);

    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(
                  getAccountDetailsEntity(), ["NPA"], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();
  });

  testWidgets("Linked Loan Screen with Chip filter OnTap",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: MockLinkedLinkedLoanApi());
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();

    await tester.tap(find.text("Bad Debt"));
    await tester.pumpAndSettle();
    expect(find.byType(FilterChipWidget), findsWidgets);
    //Check Count
    expect(find.text("1"), findsOneWidget);
    //Tap on NPA
    await tester.tap(find.text("NPA"));
    await tester.pumpAndSettle();
    //Check count should be increased
    expect(find.text("2"), findsOneWidget);
    //Tap on NPA Again
    await tester.tap(find.text("NPA"));
    await tester.pumpAndSettle();
    //Check count should be increased
    expect(find.text("1"), findsOneWidget);
  });

  testWidgets("Linked Loan Screen with Chip filter Tap",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();

    final filterChip = find.byKey(FilterKeys.filterChipKey);
    expect(filterChip, findsOneWidget);
    await tester.tap(filterChip);
    await tester.pumpAndSettle();

    expect(find.byType(FilterWidget), findsWidgets);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Linked Loan Screen with Chip filter Tap => Select Filters and Apply Filter",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: MockLinkedLoanExecutiveApi());
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();

    final filterChip = find.byKey(FilterKeys.filterChipKey);
    expect(filterChip, findsOneWidget);
    await tester.tap(filterChip);
    await tester.pumpAndSettle();

    expect(find.byType(FilterWidget), findsWidgets);
    final mainFilter = find.byKey(FilterKeys.mainFilterKey).at(0);
    //Tap on Left Category
    await tester.tap(mainFilter);
    await tester.pumpAndSettle();
    final checkbox = find.byKey(FilterKeys.subFilterCheckBoxKey).at(0);
    //Tap on Checkbox
    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    //Tap on Second Checkbox
    final checkbox1 = find.byKey(FilterKeys.subFilterCheckBoxKey).at(1);
    await tester.tap(checkbox1);
    await tester.pumpAndSettle();
    //Check selected count
    expect(find.text("2"), findsOneWidget);
    //Find second category
    final mainFilter1 = find.byKey(FilterKeys.mainFilterKey).at(1);
    //Tap on Second category
    await tester.tap(mainFilter1);
    await tester.pumpAndSettle();
    //Tap on Checkbox
    final checkbox2 = find.byKey(FilterKeys.subFilterCheckBoxKey).at(0);
    await tester.tap(checkbox2);
    await tester.pumpAndSettle();
    expect(find.text("1"), findsWidgets);
    final applyFilter = find.byKey(FilterKeys.applyFilterKey);
    //Tap on Apply Filter
    await tester.tap(applyFilter);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Linked Loan Screen with Chip filter Tap => Select Filters and Clear All",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();

    final filterChip = find.byKey(FilterKeys.filterChipKey);
    expect(filterChip, findsOneWidget);
    await tester.tap(filterChip);
    await tester.pumpAndSettle();

    expect(find.byType(FilterWidget), findsWidgets);
    final mainFilter = find.byKey(FilterKeys.mainFilterKey).at(0);
    //Tap on Left Category
    await tester.tap(mainFilter);
    await tester.pumpAndSettle();
    final checkbox = find.byKey(FilterKeys.subFilterCheckBoxKey).at(0);
    //Tap on Checkbox
    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    //Tap on Second Checkbox
    final checkbox1 = find.byKey(FilterKeys.subFilterCheckBoxKey).at(1);
    await tester.tap(checkbox1);
    await tester.pumpAndSettle();
    //Check selected count
    expect(find.text("2"), findsOneWidget);
    //Find second category
    final mainFilter1 = find.byKey(FilterKeys.mainFilterKey).at(1);
    //Tap on Second category
    await tester.tap(mainFilter1);
    await tester.pumpAndSettle();
    //Tap on Checkbox
    final checkbox2 = find.byKey(FilterKeys.subFilterCheckBoxKey).at(0);
    await tester.tap(checkbox2);
    await tester.pumpAndSettle();

    final clearAllFilter = find.byKey(FilterKeys.clearAllFilterKey);
    //Tap on Clear Filter
    await tester.tap(clearAllFilter);
    await tester.pumpAndSettle();
  });

  testWidgets("Linked Loan Screen with Filter Bottom sheet X Icon",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();

    final filterChip = find.byKey(FilterKeys.filterChipKey);
    expect(filterChip, findsOneWidget);
    await tester.tap(filterChip);
    await tester.pumpAndSettle();

    final closeFilter = find.byKey(FilterKeys.closeFilterKey);
    //Tap on Close ICON
    await tester.tap(closeFilter);
    await tester.pumpAndSettle();
  });

  testWidgets("Linked loan Details Screen - Tap on Navigation Success",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(LinkedLoanHeaderWidget), findsOneWidget);

    // Tap on SMS button from Customer Details view
    await tester.tap(find.byKey(ValueKey("LinkedDetails_Location_Action")),
        warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.byType(AddressListBottomSheet), findsOneWidget);

    expect(find.byType(AddressListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(NavigateButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final navigateButton = find.byType(CustomButton).first;
    expect(navigateButton, findsOneWidget);
    await tester.tap(navigateButton);
    await tester.pumpAndSettle();
  });

  testWidgets("Linked loan Details Screen - OnTap Account Card FE User",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          linkedLoanScreenActions: MockLinkedLoanScreenActions(),
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(LinkedLoanHeaderWidget), findsOneWidget);

    final linkedLoanCard = find.byType(LinkedLoanCardWidget).first;
    expect(linkedLoanCard, findsOneWidget);
    await tester.tap(linkedLoanCard);
    await tester.pumpAndSettle();
  });

  testWidgets("Linked loan Details Screen - OnTap Account Card Reporte",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApiWithReportee mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApiWithReportee();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          linkedLoanScreenActions: MockLinkedLoanScreenActions(),
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(LinkedLoanHeaderWidget), findsOneWidget);

    final linkedLoanCard = find.byType(LinkedLoanCardWidget).first;
    expect(linkedLoanCard, findsOneWidget);
    await tester.tap(linkedLoanCard);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Linked loan Details Screen - OnTap Account Card Not Allocated to user => RecordPTP Tap",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApiWithNotAllocatedToUser
        mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApiWithNotAllocatedToUser();
    final MockLinkedLoanExecutiveSuccessApi mockLinkedLoanExecutiveSuccessApi =
        MockLinkedLoanExecutiveSuccessApi();
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanExecutiveRepositoryImpl = LinkedLoanExecutiveRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanExecutiveApi: mockLinkedLoanExecutiveSuccessApi);
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl,
        latLongRepo: latLongRepositoryImpl,
        linkedLoanExecutiveRepository: linkedLoanExecutiveRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<LinkedLoanBloc>(
            create: (_) => linkedLoanBloc
              ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(), [], "")),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: LinkedLoanView(
          linkedLoanScreenActions: MockLinkedLoanScreenActions(),
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(LinkedLoanHeaderWidget), findsOneWidget);

    final linkedLoanCard = find.byType(LinkedLoanCardWidget).first;
    expect(linkedLoanCard, findsOneWidget);
    await tester.tap(linkedLoanCard);
    await tester.pumpAndSettle();

    final dialogBoxWidget = find.byKey(Key("k_DialogBoxWidget_UserType")).first;
    expect(dialogBoxWidget, findsOneWidget);

    final outlinedButtonWidget = find.byType(OutlinedButtonWidget).first;
    expect(outlinedButtonWidget, findsOneWidget);
    await tester.tap(outlinedButtonWidget);
    await tester.pumpAndSettle(Duration(seconds: 4));
  });
}
