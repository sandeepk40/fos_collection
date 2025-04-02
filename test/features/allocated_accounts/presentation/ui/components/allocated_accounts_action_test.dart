import "dart:ui";

import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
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
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "package:mocktail/mocktail.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource_test.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../common/account/mock_data/mock_allocated_accounts_remote_data_source.dart";

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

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
  late MockUserInfoRepository mockUserInfoRepository;
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  UserInfoEntity userInfoEntity = UserInfoEntity(
      name: "Swapnil",
      branchCode: "HO",
      designationCode: "L4DH",
      empCode: "24004088",
      emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
      mobileNo: "9678006780");

  accountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      allocatedAccountApi: MockAllocatedAccountSuccessApi(),
      dbSource: MockAllocatedAccountSyncDBSource(),
      accountListingDbDataSource: MockAllocatedAccountsDbSource());

  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()),
      allocatedAccountsRepository: accountsRepositoryImpl);

  final AccountsSearchBloc accountsSearchBloc =
      AccountsSearchBloc(accountListingRepo: accountsRepositoryImpl);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    allocatedAccountsActions = AllocatedAccountsActions();
    mockOnlineCallApi = MockOnlineCallApi();
    mockAllocatedAccountSuccessApi = MockAllocatedAccountSuccessApi();
    mockAllocatedAccountsDbSource = MockAllocatedAccountsDbSource();
    mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
    mockUserInfoRepository = MockUserInfoRepository();
    accountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        allocatedAccountApi: mockAllocatedAccountSuccessApi,
        dbSource: mockAllocatedAccountSyncDBSource,
        accountListingDbDataSource: mockAllocatedAccountsDbSource);
    mockAccountDetailsRepository = MockAccountDetailsRepository();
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
  testWidgets("Allocated Accounts - Actions  Navigate to Account Details",
      (WidgetTester tester) async {
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
        accountListingRepo: accountsRepositoryImpl,
        filterRepositoryRepo: filterRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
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
        loanAccountNumber: "123456",
        contactNumberList: contactNumberList,
        contactAddressList: [],
        userName: "Testing",
        customerEmail: "",
        legalInitiated: false);
    await tester.pumpAndSettle();
    expect(find.byType(AccountDetailsScreen), findsNothing);
  });
  testWidgets("Allocated Accounts - Actions  Navigate to Help Desk",
      (WidgetTester tester) async {
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
      accountListingRepo: accountsRepositoryImpl,
      filterRepositoryRepo: filterRepositoryImpl,
      onlineCallRepo: onlineCallRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      accountDetailsRepository: mockAccountDetailsRepository,
    );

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
    //Tap on Help Desk
    AllocatedAccountsActions().onHelpDeskKebabMenuTap();
    await tester.pumpAndSettle();
    expect(find.byType(RaiseATicketScreen), findsNothing);
  });
  testWidgets("Allocated Accounts - Actions  Navigate to Back",
      (WidgetTester tester) async {
    final AllocatedAccountsBloc accountsBloc = AllocatedAccountsBloc(
      accountListingRepo: accountsRepositoryImpl,
      filterRepositoryRepo: filterRepositoryImpl,
      onlineCallRepo: onlineCallRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      accountDetailsRepository: mockAccountDetailsRepository,
    );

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
    //Tap on Back
    //TODO allocatedAccountsActions.onBackTap(widget);
    // await tester.pumpAndSettle();
    // expect(find.byType(AllocatedAccountsView), findsOneWidget);
  });
}
