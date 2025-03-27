import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/filter/domain/filter_category_entity.dart";
import "package:dls/widgets/filter/domain/search_filter_entity.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/components/custom_button.dart";
import "package:fos_collection/core/components/custom_radio_button.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/utils/user_session_info.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/accounts/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:fos_collection/features/accounts/account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/accounts/allocated_accounts/filter_enum.dart";
import "package:fos_collection/features/accounts/allocated_accounts/filter_type.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/allocated_account_list_widget.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/chip_filter_widget.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/customer_search_drop_down_widget.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/cloud_telephony/widget/call_widget.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:realm/realm.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource_test.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../common/account/mock_data/mock_allocated_accounts_remote_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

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

void main() async {
  late AllocatedAccountsFiltersRemoteDataSource filterApi;
  late AllocatedAccountsFiltersRepositoryImpl filterRepositoryImpl;
  late MockAllocatedAccountsFiltersDbDataSource mockFiltersDbDataSource;
  late MockAllocatedAccountsActions mockActions;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockUserInfoRepository mockUserInfoRepository;
  late UserSessionInfo userSessionInfo;
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()),
      allocatedAccountsRepository: MockAllocatedAccountsRepository());

  final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
      AllocatedAccountsRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          allocatedAccountApi: MockAllocatedAccountSuccessApi(),
          dbSource: MockAllocatedAccountSyncDBSource(),
          accountListingDbDataSource: MockAllocatedAccountsDbSource());

  final AccountsSearchBloc accountsSearchBloc =
      AccountsSearchBloc(accountListingRepo: accountsRepositoryImpl);
  UserInfoEntity userInfoEntity = UserInfoEntity(
      name: "Swapnil",
      branchCode: "HO",
      designationCode: "L4DH",
      empCode: "24004088",
      emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
      mobileNo: "9678006780");

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockActions = MockAllocatedAccountsActions();
    WidgetsFlutterBinding.ensureInitialized();
    filterApi = MockAllocatedAccountsFiltersRemoteDataSource();
    mockFiltersDbDataSource = MockAllocatedAccountsFiltersDbDataSource();
    filterRepositoryImpl = AllocatedAccountsFiltersRepositoryImpl(
        filterApi, mockFiltersDbDataSource);
    mockUserInfoRepository = MockUserInfoRepository();
    userSessionInfo = UserSessionInfo();
    userSessionInfo.userInfoEntity = UserInfoEntity(mobileNo: "9876543211");
    mockAccountDetailsRepository = MockAccountDetailsRepository();
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
      (_) => Future.value(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: userInfoEntity.branchCode,
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole,
          userType: userInfoEntity.userType)),
    );
  });

  testWidgets("Allocated Accounts - Tap on CustomerSearchDropDownWidget",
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    FilterCategoryEntity listItemSort = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kSortBy,
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kFilter,
        filterCategoryType: FilterCategoryType.filter);
    SearchFilterEntity sfe =
        SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);

    accountsBloc.emit(AllocatedAccountsWithFilterDataState(
      isSearched: true,
      searchFilterModel: sfe,
    ));
    await tester.pumpAndSettle();

    final appBarFullScreenWidget =
        find.byType(AppBarFullScreenWidget, skipOffstage: false);
    expect(appBarFullScreenWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final searchIcon =
        find.byIcon(FOSIcons.search_icon, skipOffstage: false).first;
    expect(searchIcon, findsOneWidget);
    await tester.tap(searchIcon);
    await tester.pumpAndSettle();

    final customerSearchDropDownWidget =
        find.byType(CustomerSearchDropDownWidget, skipOffstage: false);
    expect(customerSearchDropDownWidget, findsOneWidget);
    await tester.pumpAndSettle();

    var searchText = find.byKey(ValueKey("search_widget_x_icon"));
    await tester.enterText(searchText, "LOR");
    expect(find.text("LOR"), findsOneWidget);
    await tester.pumpAndSettle();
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
        accountDetailsRepository: mockAccountDetailsRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final AccountsSearchBloc accountsSearchBloc =
        AccountsSearchBloc(accountListingRepo: accountsRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final AccountsSearchBloc accountsSearchBloc =
        AccountsSearchBloc(accountListingRepo: accountsRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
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

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact - show bottom sheet",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
      accountListingRepo: accountsRepositoryImpl,
      accountDetailsRepository: mockAccountDetailsRepository,
      filterRepositoryRepo: filterRepositoryImpl,
      onlineCallRepo: callRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
    );

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
            BlocProvider<CloudTelephonyBloc>(
                create: (_) => cloudTelephonyBloc1),
            BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
          ],
          child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets("AllocatedAccount - Cloud Telephony - No Data",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();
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
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository());

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
            BlocProvider<CloudTelephonyBloc>(
                create: (_) => cloudTelephonyBloc1),
            BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
          ],
          child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact-Call Started-Call Completed ",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
            BlocProvider<CloudTelephonyBloc>(
                create: (_) => cloudTelephonyBloc1),
            BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
          ],
          child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact-Call Not Connected ",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApiNotConnected mockCallStatusApiNotConnected =
        MockCallStatusApiNotConnected();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApiNotConnected);
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
            BlocProvider<CloudTelephonyBloc>(
                create: (_) => cloudTelephonyBloc1),
            BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
          ],
          child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact-Call Failure ",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusFailureApi mockCallStatusFailureApi =
        MockCallStatusFailureApi();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusFailureApi);
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
            BlocProvider<CloudTelephonyBloc>(
                create: (_) => cloudTelephonyBloc1),
            BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
          ],
          child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle();
  });
  testWidgets(
      "AllocatedAccount - Cloud Telephony - single Contact-Call Failure ",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApiWithSingleContact
        mockAllocatedAccountSuccessApiWithSingleContacts =
        MockAllocatedAccountSuccessApiWithSingleContact();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusFailureApi mockCallStatusFailureApi =
        MockCallStatusFailureApi();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithSingleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: MockAllocatedAccountsDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusFailureApi);
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
            BlocProvider<CloudTelephonyBloc>(
                create: (_) => cloudTelephonyBloc1),
            BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
          ],
          child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Allocated Accounts - Listing Page with Data selectedFilter is available",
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
        accountDetailsRepository: mockAccountDetailsRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(
        allocatedAccountsActions: mockActions,
        selectedFilter:
            FilterType(filterEnum: FilterEnum.threeBrokenPTP, isFilter: false),
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
  });

  testWidgets("Allocated Accounts - Listing Page with Data isFilter is false",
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
        accountDetailsRepository: mockAccountDetailsRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(
          allocatedAccountsActions: mockActions,
          selectedFilter:
              FilterType(filterEnum: FilterEnum.unpaidCCcases, isFilter: true)),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //ChipFilterWidget
    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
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
        accountDetailsRepository: mockAccountDetailsRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
      ],
      child: AllocatedAccountsView(allocatedAccountsActions: mockActions),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final filterKey = find.byKey(AllocatedAccountsWidgetKeys.sortFilterByFEKey);
    expect(filterKey, findsOneWidget);
    // tap on Filter Chip
    await tester.tap(filterKey);
    await tester.pumpAndSettle();
    //Check Filter List
    expect(find.byType(ListView), findsWidgets);
    final mainFilter = find.text("Broken PTP");
    // //Tap on Left Category
    await tester.tap(mainFilter);
    // await tester.pumpAndSettle();
    // final checkbox =
    //     find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    // //Tap on Checkbox
    // await tester.tap(checkbox);
    // await tester.pumpAndSettle();
    // //Tap on Second Checkbox
    // final checkbox1 =
    //     find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(1);
    // await tester.tap(checkbox1);
    // await tester.pumpAndSettle();
    // //Check selected count
    // expect(find.text("2"), findsOneWidget);
    // //Find second category
    // final mainFilter1 =
    //     find.byKey(AllocatedAccountsWidgetKeys.mainFilterKey).at(1);
    // //Tap on Second category
    // await tester.tap(mainFilter1);
    // await tester.pumpAndSettle();
    // //Tap on Checkbox
    // final checkbox2 =
    //     find.byKey(AllocatedAccountsWidgetKeys.subFilterCheckBoxKey).at(0);
    // await tester.tap(checkbox2);
    // await tester.pumpAndSettle();
    // expect(find.text("1"), findsWidgets);
    // final applyFilter = find.byKey(AllocatedAccountsWidgetKeys.applyFilterKey);
    // //Tap on Apply Filter
    // await tester.tap(applyFilter);
    // await tester.pumpAndSettle();
    // expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
  });
}
