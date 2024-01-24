import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/accounts/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:fos_collection/features/accounts/account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/allocated_account_list_widget.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/chip_filter_widget.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../data/datasource/remote/local/allocated_accounts_db_datasource_test.dart";
import "../../../mock_data/mock_allocated_accounts_remote_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late AllocatedAccountsFiltersRemoteDataSource filterApi;
  late AllocatedAccountsFiltersRepositoryImpl filterRepositoryImpl;
  late MockAllocatedAccountsFiltersDbDataSource mockFiltersDbDataSource;
  late MockOnlineCallApi mockOnlineCallApi;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late MockAllocatedAccountsActions mockActions;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBuildContext mockBuildContext;
  late MockCallStatusStartedApi mockCallStatusStartedApi;
  late MockCallStatusCompletedApi mockCallStatusCompletedApi;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockActions = MockAllocatedAccountsActions();
    mockNavigatorObserver = MockNavigatorObserver();
    mockBuildContext = MockBuildContext();
    WidgetsFlutterBinding.ensureInitialized();
    filterApi = MockAllocatedAccountsFiltersRemoteDataSource();
    mockFiltersDbDataSource = MockAllocatedAccountsFiltersDbDataSource();
    filterRepositoryImpl = AllocatedAccountsFiltersRepositoryImpl(
        filterApi, mockFiltersDbDataSource);
    mockOnlineCallApi = MockOnlineCallApi();
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallApi);
    mockCallStatusCompletedApi = MockCallStatusCompletedApi();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusCompletedApi);
  });

  testWidgets("Allocated Accounts - Listing Page with Data",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //ChipFilterWidget
    expect(find.byType(ChipFilterWidget), findsWidgets);

    final cardKey =
        find.byKey(AllocatedAccountsWidgetKeys.accountCardKey).first;
    expect(cardKey, findsOneWidget);
    //tap on card
    await tester.tap(cardKey);
    await tester.pumpAndSettle();
    expect(find.byType(ChipFilterWidget), findsWidgets);
    //TODO verify(mockNavigatorObserver.didPush(any, any).called(1);
    //Check kebab menu
    //TODO: -Need to fix
    /*final kebabMenuKey =
        find.byKey(AllocatedAccountsWidgetKeys.accountKebabMenuKey).first;
    expect(kebabMenuKey, findsOneWidget);
    await tester.tap(kebabMenuKey);
    await tester.pumpAndSettle();
    expect(find.byType(ChipFilterWidget), findsWidgets);*/
  });
  testWidgets("Allocated Accounts - Listing Page with No Data",
      (WidgetTester tester) async {
    final MockAllocatedAccountNoResponseApi mockAllocatedAccountsApi =
        MockAllocatedAccountNoResponseApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountsApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
    expect(
        find.byKey(AllocatedAccountsWidgetKeys.noDataFoundKey), findsOneWidget);
  });
  testWidgets("Allocated Accounts - Listing Page - Collection Chip Tapped",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
    //Look for ChipFilterWidget
    expect(find.byType(ChipFilterWidget), findsWidgets);
    //Tap on Open PTP Chip
    await tester.tap(find.text("Open PTP"));
    await tester.pumpAndSettle();
    expect(find.byType(ChipFilterWidget), findsWidgets);
    //Check Count
    expect(find.text("1"), findsOneWidget);
    //Tap on Broken PTP
    await tester.tap(find.text("Broken PTP"));
    await tester.pumpAndSettle();
    //Check count should be increased
    expect(find.text("2"), findsOneWidget);
    //Tap on Broken PTP Again
    await tester.tap(find.text("Broken PTP"));
    await tester.pumpAndSettle();
    //Check count should be increased
    expect(find.text("1"), findsOneWidget);
  });

  testWidgets("Allocated Accounts - Search Page with Search Result",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final searchControl = find.byKey(AllocatedAccountsWidgetKeys.mainSearchKey);
    expect(searchControl, findsOneWidget);
    //Tap on Search Icon
    await tester.tap(searchControl);
    await tester.pumpAndSettle();
    final searchText =
        find.byKey(Key(AllocatedAccountsConstants.kSearchWidgetXIconKey));
    expect(searchText, findsOneWidget);
    //Enter search Text
    await tester.enterText(find.byType(TextField), "12345");
    await tester.pumpAndSettle();
    final searchKey =
        find.byKey(Key(AllocatedAccountsConstants.kSearchWidgetSearchIconKey));
    expect(searchKey, findsOneWidget);
    //Tap on Search Icon
    await tester.tap(searchKey);
    await tester.pumpAndSettle();
    //Check Search Result
    expect(find.byKey(AllocatedAccountsWidgetKeys.searchResultKey),
        findsOneWidget);
    //Tap on X icon
    final closeIconKey =
        find.byKey(Key(AllocatedAccountsConstants.kSearchWidgetSearchIconKey));
    await tester.tap(closeIconKey);
    await tester.pumpAndSettle();
    //Text control should be empty
    expect(find.text("12345"), findsNothing);
    await tester.enterText(find.byType(TextField), "78901");
    await tester.pumpAndSettle();
    expect(find.text("78901"), findsOneWidget);
    //Navigate back to List page
    //Key("search_result_back_key")
    final backNavKey =
        find.byKey(AllocatedAccountsWidgetKeys.searchResultBackKey);
    //Tap on Back Button
    await tester.tap(backNavKey);
    await tester.pumpAndSettle();
    //Look for Search Key
    expect(searchKey, findsNothing);
  });
  testWidgets("Allocated Accounts - Search Page with NO Search Data",
      (WidgetTester tester) async {
    final MockAllocatedAccountNoResponseApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountNoResponseApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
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
    //No Search result scenario
    expect(
        find.byKey(AllocatedAccountsWidgetKeys.noDataFoundKey), findsOneWidget);
  });
  testWidgets("Allocated Accounts - Tap on Filter Chip",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.filterChipKey);
    expect(filterKey, findsOneWidget);
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsWidgets);
  });
  testWidgets("Allocated Accounts - Tap on Sort Chip",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.filterChipKey);
    expect(filterKey, findsOneWidget);
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsWidgets);
  });
  testWidgets(
      "Allocated Accounts - Filter & Sort Screen Select Filters and Apply Filter",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.filterChipKey);
    expect(filterKey, findsOneWidget);
    //tap on Filter Chip
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    //Check Filter List
    expect(find.byType(ListView), findsWidgets);
    final mainFilter =
        find.byKey(AllocatedAccountsWidgetKeys.mainFilterKey).at(0);
    //Tap on Left Category
    await tester.tap(mainFilter);
    await tester.pumpAndSettle();
    final checkbox =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    //Tap on Checkbox
    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    //Tap on Second Checkbox
    final checkbox1 =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(1);
    await tester.tap(checkbox1);
    await tester.pumpAndSettle();
    //Check selected count
    expect(find.text("2"), findsOneWidget);
    //Find second category
    final mainFilter1 =
        find.byKey(AllocatedAccountsWidgetKeys.mainFilterKey).at(1);
    //Tap on Second category
    await tester.tap(mainFilter1);
    await tester.pumpAndSettle();
    //Tap on Checkbox
    final checkbox2 =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    await tester.tap(checkbox2);
    await tester.pumpAndSettle();
    expect(find.text("1"), findsWidgets);
    final applyFilter = find.byKey(AllocatedAccountsWidgetKeys.applyFilterKey);
    //Tap on Apply Filter
    await tester.tap(applyFilter);
    await tester.pumpAndSettle();
    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
  });
  testWidgets(
      "Allocated Accounts - Filter & Sort Screen Select Filters and tap on Clear All",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.filterChipKey);
    expect(filterKey, findsOneWidget);
    //tap on Filter Chip
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    //Check Filter List
    expect(find.byType(ListView), findsWidgets);
    final mainFilter =
        find.byKey(AllocatedAccountsWidgetKeys.mainFilterKey).at(0);
    //Tap on Left Category
    await tester.tap(mainFilter);
    await tester.pumpAndSettle();
    final checkbox =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    //Tap on Checkbox
    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    //Tap on Second Checkbox
    final checkbox1 =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(1);
    await tester.tap(checkbox1);
    await tester.pumpAndSettle();
    //Check selected count
    expect(find.text("2"), findsOneWidget);
    //Find second category
    final mainFilter1 =
        find.byKey(AllocatedAccountsWidgetKeys.mainFilterKey).at(1);
    //Tap on Second category
    await tester.tap(mainFilter1);
    await tester.pumpAndSettle();
    //Tap on Checkbox
    final checkbox2 =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    await tester.tap(checkbox2);
    await tester.pumpAndSettle();
    expect(find.text("1"), findsWidgets);
    final clearAllFilter =
        find.byKey(AllocatedAccountsWidgetKeys.clearAllFilterKey);
    //Tap on Clear Filter
    await tester.tap(clearAllFilter);
    await tester.pumpAndSettle();
    expect(find.text("2"), findsNothing);
    final applyFilter = find.byKey(AllocatedAccountsWidgetKeys.applyFilterKey);
    //Tap on Apply Filter
    await tester.tap(applyFilter);
    await tester.pumpAndSettle();
    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
  });
  testWidgets("Allocated Accounts - Filter and Sort Screen Tap on Sort",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.sortChipKey);
    expect(filterKey, findsOneWidget);
    //tap on Filter Chip
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    //Check Filter List
    expect(find.byType(ListView), findsWidgets);

    final radioButton =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterRadioBoxKey).at(0);
    //Tap on radio
    await tester.tap(radioButton);
    await tester.pumpAndSettle();
    expect(find.text("1"), findsWidgets);
  });
  testWidgets(
      "Allocated Accounts - Filter & Sort Screen Select Filters and tap on Clear All",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.filterChipKey);
    expect(filterKey, findsOneWidget);
    //tap on Filter Chip
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    //Check Filter List
    expect(find.byType(ListView), findsWidgets);
    final mainFilter =
        find.byKey(AllocatedAccountsWidgetKeys.mainFilterKey).at(0);
    //Tap on Left Category
    await tester.tap(mainFilter);
    await tester.pumpAndSettle();
    final checkbox =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    //Tap on Checkbox
    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    //Tap on Second Checkbox
    final checkbox1 =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(1);
    await tester.tap(checkbox1);
    await tester.pumpAndSettle();
    //Check selected count
    expect(find.text("2"), findsOneWidget);
    //Find second category
    final mainFilter1 =
        find.byKey(AllocatedAccountsWidgetKeys.mainFilterKey).at(1);
    //Tap on Second category
    await tester.tap(mainFilter1);
    await tester.pumpAndSettle();
    //Tap on Checkbox
    final checkbox2 =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    await tester.tap(checkbox2);
    await tester.pumpAndSettle();
    expect(find.text("1"), findsWidgets);
    final clearAllFilter =
        find.byKey(AllocatedAccountsWidgetKeys.clearAllFilterKey);
    //Tap on Clear Filter
    await tester.tap(clearAllFilter);
    await tester.pumpAndSettle();
    expect(find.text("2"), findsNothing);
    final applyFilter = find.byKey(AllocatedAccountsWidgetKeys.applyFilterKey);
    //Tap on Apply Filter
    await tester.tap(applyFilter);
    await tester.pumpAndSettle();
    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
  });
  testWidgets("Allocated Accounts - Filter and Sort Screen Tap on X Icon",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.sortChipKey);
    expect(filterKey, findsOneWidget);
    //tap on Filter Chip
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    //Check Filter List
    expect(find.byType(ListView), findsWidgets);

    final radioButton =
        find.byKey(AllocatedAccountsWidgetKeys.subFilterRadioBoxKey).at(0);
    //Tap on radio
    await tester.tap(radioButton);
    await tester.pumpAndSettle();
    expect(find.text("1"), findsWidgets);
    final closeFilter = find.byKey(AllocatedAccountsWidgetKeys.closeFilterKey);
    //Tap on Close ICON
    await tester.tap(closeFilter);
    await tester.pumpAndSettle();
    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
  });

  testWidgets("AllocatedAccountCardTap - accounts card tap Case",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final callIcon = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle();
  });

  testWidgets("OnlineCallIconTap - CallIcon Case", (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final callIcon =
        find.byIcon(FOSIcons.phone_icon, skipOffstage: false).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle();
  });

  testWidgets("OnlineCallBottomSheetCase - Call BottomSheet Case",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final callIcon =
        find.byIcon(FOSIcons.phone_icon, skipOffstage: false).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle();
  });

  testWidgets("OnlineCallFailureCase - Call Failure Case",
      (WidgetTester tester) async {
    loggedInUserMobileNumber = "9112121212";
    final MockOnlineCallFailureApi mockOnlineCallFailureApi =
        MockOnlineCallFailureApi();
    var onlineCallFailureRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallFailureApi);
    final MockAllocatedAccountSuccessApiWithSingleContact
        mockAllocatedAccountSuccessApiWithSingleContact =
        MockAllocatedAccountSuccessApiWithSingleContact();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithSingleContact,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallFailureRepositoryImpl,
        connectivityInfo: MockNetworkConnectivityInfo(),
        callStatusRepository: callStatusRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final callIcon =
        find.byIcon(FOSIcons.phone_icon, skipOffstage: false).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle();
  });

  testWidgets("OnlineCallSuccessCase - Call Success Case",
      (WidgetTester tester) async {
    loggedInUserMobileNumber = "9112121212";
    final MockAllocatedAccountSuccessApiWithSingleContact
        mockAllocatedAccountSuccessApiWithSingleContact =
        MockAllocatedAccountSuccessApiWithSingleContact();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithSingleContact,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        connectivityInfo: MockNetworkConnectivityInfo(),
        callStatusRepository: callStatusRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AllocatedAccountsBloc>(
        create: (_) => accountsBloc,
        child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final callIcon =
        find.byIcon(FOSIcons.phone_icon, skipOffstage: false).first;
    expect(callIcon, findsOneWidget);
    // TODO: Need to check later on Ram or Indrajeet
    // await tester.tap(callIcon);
    // await tester.pumpAndSettle();
  });
}
