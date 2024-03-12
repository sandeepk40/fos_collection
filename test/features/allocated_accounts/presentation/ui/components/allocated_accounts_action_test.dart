import "dart:ui";

import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "package:fos_collection/features/accounts/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:fos_collection/features/accounts/account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/chip_filter_widget.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/helpdesk/presentation/ui/RaiseHelpDeskMenuItemAction.dart";
import "package:fos_collection/features/helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "package:mocktail/mocktail.dart";
import '../../../../account_filter/presentation/ui/filter_screen_test.dart';
import "../../../../common/testable_widget_wrapper.dart";
import "../../../data/datasource/remote/local/allocated_accounts_db_datasource_test.dart";
import "../../../mock_data/mock_allocated_accounts_remote_data_source.dart";

void main() async {
  late AllocatedAccountsActions allocatedAccountsActions;
  late MockOnlineCallApi mockOnlineCallApi;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi;
  late MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource;
  late AllocatedAccountsRepositoryImpl accountsRepositoryImpl;
  late AllocatedAccountsFiltersRemoteDataSource filterApi;
  late AllocatedAccountsFiltersRepositoryImpl filterRepositoryImpl;
  late MockAllocatedAccountsFiltersDbDataSource mockFiltersDbDataSource;
  late MockCallStatusCompletedApi mockCallStatusCompletedApi;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;

  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()));

  accountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      allocatedAccountApi: MockAllocatedAccountSuccessApi(),
      dbSource: MockAllocatedAccountSyncDBSource(),
      accountListingDbDataSource: MockAllocatedAccountsDbSource());

  final AccountsSearchBloc accountsSearchBloc = AccountsSearchBloc(
      accountListingRepo: accountsRepositoryImpl);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    allocatedAccountsActions = AllocatedAccountsActions();
    mockOnlineCallApi = MockOnlineCallApi();
    mockAllocatedAccountSuccessApi = MockAllocatedAccountSuccessApi();
    mockAllocatedAccountsDbSource = MockAllocatedAccountsDbSource();
    mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
    accountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        allocatedAccountApi: mockAllocatedAccountSuccessApi,
        dbSource: mockAllocatedAccountSyncDBSource,
        accountListingDbDataSource: mockAllocatedAccountsDbSource);
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallApi);
    filterApi = MockAllocatedAccountsFiltersRemoteDataSource();
    mockFiltersDbDataSource = MockAllocatedAccountsFiltersDbDataSource();
    filterRepositoryImpl = AllocatedAccountsFiltersRepositoryImpl(
        filterApi, mockFiltersDbDataSource);
    mockCallStatusCompletedApi = MockCallStatusCompletedApi();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusCompletedApi);
  });
  testWidgets("Allocated Accounts - Actions  Navigate to Account Details",
      (WidgetTester tester) async {
    final mockObserver = MockNavigatorObserver();
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);

    final widget = TestableWidgetWrapperWithoutNavigator(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
          BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
        ],
        child: AllocatedAccountsView(
            allocatedAccountsActions: allocatedAccountsActions),
      ),
      // mockObserver: mockObserver,
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    //ChipFilterWidget
    expect(find.byType(ChipFilterWidget), findsWidgets);
    List<ContactNumberEntity>? contactNumberList = [];
    //Tap on Account Card
    allocatedAccountsActions.onCardTap(
        "123456", contactNumberList, [],"Testing", "",false);
    await tester.pumpAndSettle();
    expect(find.byType(AccountDetailsScreen), findsNothing);
  });
  testWidgets("Allocated Accounts - Actions  Navigate to Help Desk",
      (WidgetTester tester) async {
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);

    final widget = TestableWidgetWrapperWithoutNavigator(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
          BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
        ],
        child: AllocatedAccountsView(
            allocatedAccountsActions: allocatedAccountsActions),
      ),
      // mockObserver: mockObserver,
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    //ChipFilterWidget
    expect(find.byType(ChipFilterWidget), findsWidgets);
    List<ContactNumberEntity>? contactNumberList = [];
    //Tap on Help Desk
    RaiseHelpDeskMenuItemAction().onHelpDeskKebabMenuTap("test@mahindra.com");
    await tester.pumpAndSettle();
    expect(find.byType(RaiseATicketScreen), findsNothing);
  });
  testWidgets("Allocated Accounts - Actions  Navigate to Back",
      (WidgetTester tester) async {
    MockBuildContext context = MockBuildContext();
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl);

    final widget = TestableWidgetWrapperWithoutNavigator(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AllocatedAccountsBloc>(create: (_) => accountsBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
          BlocProvider<AccountsSearchBloc>(create: (_) => accountsSearchBloc),
        ],
        child: AllocatedAccountsView(
            allocatedAccountsActions: allocatedAccountsActions),
      ),
      // mockObserver: mockObserver,
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    //ChipFilterWidget
    expect(find.byType(ChipFilterWidget), findsWidgets);
    List<ContactNumberEntity>? contactNumberList = [];
    //Tap on Back
    //TODO allocatedAccountsActions.onBackTap(widget);
    // await tester.pumpAndSettle();
    // expect(find.byType(AllocatedAccountsView), findsOneWidget);
  });
}
