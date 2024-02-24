import "package:database/collection/user_location/tables/user_location_data.dart";
import "package:database/user/user_account_database_connector.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/mmfsl_branch_list_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/user_bank_list_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/bloc/bank_branch_deposition_bloc.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/place_of_deposit_widget.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/searchable_drop_down_widget.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/mmfsl_branch_list_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";

import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../../../common/user/data/repository_imp/user_info_repository_impl_test.dart";
import "../../mock_data/mock_bank_branch_deposition_remote_data_source.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {
  @override
  UserLocationData? getUserLocationData() {
    return UserLocationData();
  }

  @override
  Future<bool> storeUserLocationData(
      {required double latitude,
      required double longitude,
      required DateTime currentDate}) {
    return Future.value(true);
  }
}

void main() {
  late BankBranchDepositionRepositoryImpl bankBranchDepositionRepositoryImpl;
  late UserBankListRepositoryImpl userBankListRepositoryImpl;
  late MMFSLBranchListRepositoryImpl mmfslBranchListRepositoryImpl;
  late UnDepositedPaymentsRepositoryImpl unDepositedPaymentsRepositoryImpl;
  late MockBankBranchDepositionSuccessApi mockBankBranchDepositionSuccessApi;
  late MockBankBranchDepositionFailureApi mockBankBranchDepositionFailureApi;
  late MockBankBranchDepositionSuccessApi
      mockBankBranchDepositionBusinessSuccessApi;
  late MockBankBranchDepositionFailureApi
      mockBankBranchDepositionBusinessFailureApi;

  late MockMmfslBranchListFailureApi mockMmfslBranchListFailureApi;
  late MockMmfslBranchListSuccessApi mockMmfslBranchListSuccessApi;
  late MockUserBankListSuccessApi mockUserBankListSuccessApi;
  late MockUserBankListFailureApi mockUserBankListFailureApi;

  late MockUnDepositedPaymentsApi mockUnDepositedPaymentsApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBankBranchDepositionActions mockActions;
  late MockSystemStatusManagerNoData mockSystemStatusManagerNoData;
  late MockSystemStatusManagerData mockSystemStatusManagerData;
  late MockUnDepositedPaymentsDbDataSource mockUnDepositedPaymentsDbDataSource;
  late UserInfoRepositoryImpl mockUserInfoRepositoryImpl;
  late UserAccountDatabaseConnector mockUserInfoDataDBSource;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockActions = MockBankBranchDepositionActions();
    mockBankBranchDepositionSuccessApi = MockBankBranchDepositionSuccessApi();
    mockBankBranchDepositionFailureApi = MockBankBranchDepositionFailureApi();
    mockMmfslBranchListFailureApi = MockMmfslBranchListFailureApi();
    mockMmfslBranchListSuccessApi = MockMmfslBranchListSuccessApi();
    mockUserBankListFailureApi = MockUserBankListFailureApi();
    mockUserBankListSuccessApi = MockUserBankListSuccessApi();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
    mockUserInfoRepositoryImpl = UserInfoRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        userInfoApi: MockUserInfoApi(MockDio()),
        userAccountDatabaseConnector: mockUserInfoDataDBSource);

    mockBankBranchDepositionBusinessSuccessApi =
        MockBankBranchDepositionSuccessApi();
    mockBankBranchDepositionBusinessFailureApi =
        MockBankBranchDepositionFailureApi();
    mockSystemStatusManagerNoData = MockSystemStatusManagerNoData();
    mockSystemStatusManagerData = MockSystemStatusManagerData();
    mockUnDepositedPaymentsDbDataSource = MockUnDepositedPaymentsDbDataSource();
    mockUnDepositedPaymentsApi = MockUnDepositedPaymentsApi();
    unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: mockUnDepositedPaymentsApi,
        dataSource: mockUnDepositedPaymentsDbDataSource);
  });
  mockUserInfoDataDBSource = MockUserInfoDataDBSource();

  testWidgets("Bank Branch Deposition Screen - Select Place of Deposit Bank",
      (WidgetTester tester) async {
    mockUserInfoRepositoryImpl = UserInfoRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        userInfoApi: MockUserInfoApi(MockDio()),
        userAccountDatabaseConnector: mockUserInfoDataDBSource);

    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListSuccessApi,
    );

    mmfslBranchListRepositoryImpl = MMFSLBranchListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      mffslBranchListApi: mockMmfslBranchListSuccessApi,
    );

    BankBranchDepositionBloc bankBranchDepositionBloc =
        BankBranchDepositionBloc(
            bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
            userBankListRepository: userBankListRepositoryImpl,
            mmfslBranchListRepository: mmfslBranchListRepositoryImpl,
            unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
            userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
            userInfoRepository: mockUserInfoRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<BankBranchDepositionBloc>(
        create: (_) => bankBranchDepositionBloc,
        child: BankBranchDepositionView(
            bankBranchDepositionEntity: bankBranchDepositionEntity),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Select Bank for Place of Deposit Radio Buttons
    final placeOfDepositWidget =
        find.byType(PlaceOfDepositWidget, skipOffstage: false);
    expect(placeOfDepositWidget, findsOneWidget);

    final kBankButton = find.byType(Radio<String>).first;
    await tester.tap(kBankButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(
        bankBranchDepositionBloc.bankBranchDepositionEntity.placeOfDepositType,
        PlaceOfDepositType.bank);

    // Check Bank dropdown
    final dropDownWidget = find.byKey(Key("FC_BankAccount"));
    expect(dropDownWidget, findsOneWidget);
    expect(find.byKey(BankBranchDepositionWidgetKeys.ackSlip), findsOneWidget);

    // Tap on Bank dropdown
    await tester.tap(dropDownWidget, warnIfMissed: false);
    await tester.pumpAndSettle();

    await tester.tap(find.text("SBI-AMRAVATI-CURR. 01000005997"),
        warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(
        bankBranchDepositionBloc
            .bankBranchDepositionEntity
            .listBankBranchAckPisEntity
            .first
            .selectedMappedBankDetailEntity
            ?.branchName,
        "SBI-AMRAVATI-CURR. 01000005997");

    /* // TODO: Image Capture Add Button Click
    final addAckSlipButton = find.byKey(ValueKey("onEmptyImageCapture"));
    expect(addAckSlipButton, findsOneWidget);

    await tester.tap(addAckSlipButton, warnIfMissed: false);
    await tester.pumpAndSettle();*/
  });

  testWidgets(
      "Bank Branch Deposition Screen - Select Place of Deposit MMFSL Branch",
      (WidgetTester tester) async {
    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListSuccessApi,
    );

    mmfslBranchListRepositoryImpl = MMFSLBranchListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      mffslBranchListApi: mockMmfslBranchListSuccessApi,
    );

    BankBranchDepositionBloc bankBranchDepositionBloc =
        BankBranchDepositionBloc(
            bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
            userBankListRepository: userBankListRepositoryImpl,
            mmfslBranchListRepository: mmfslBranchListRepositoryImpl,
            unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
            userInfoRepository: mockUserInfoRepositoryImpl,
            userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
            systemStatusManagerImp: mockSystemStatusManagerNoData);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<BankBranchDepositionBloc>(
        create: (_) => bankBranchDepositionBloc,
        child: BankBranchDepositionView(
          bankBranchDepositionEntity: bankBranchDepositionEntity,
          bankBranchDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Select Bank for Place of Deposit Radio Buttons
    final placeOfDepositWidget =
        find.byType(PlaceOfDepositWidget, skipOffstage: false);
    expect(placeOfDepositWidget, findsOneWidget);

    // Tap on MMFSL Branch Radio Button
    final kMMFSLButton = find.byType(Radio<String>).last;
    await tester.tap(kMMFSLButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    // Check MMFSL Branch set to placeOfDepositType
    expect(
        bankBranchDepositionBloc.bankBranchDepositionEntity.placeOfDepositType,
        PlaceOfDepositType.mmfslBranch);

    // Check Bank dropdown
    expect(find.byType(TextFieldSearch), findsOneWidget);

    // Enter search Text
    await tester.enterText(find.byType(TextFieldSearch), "M");

    // Clear the search textfield
    await tester.tap(find.byKey(ValueKey("textfield_search_clear")),
        warnIfMissed: false);
    await tester.pumpAndSettle();

    // Search with MUM
    await tester.enterText(find.byType(TextFieldSearch), "MUM");

    // Check listBankMasterDB and listBankBranchAndCode is not empty
    expect(
        bankBranchDepositionBloc
            .bankBranchDepositionEntity.listMMFSLBranchDetailEntity,
        isNotEmpty);
    expect(
        bankBranchDepositionBloc
            .bankBranchDepositionEntity.listBankBranchAndCode,
        isNotEmpty);
    await tester.pumpAndSettle();

    // Select the first search result
    final bankBranchItem = find.byKey(ValueKey("search_list_detector_0"));
    await tester.tap(bankBranchItem, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(bankBranchDepositionBloc.bankBranchDepositionEntity.bankBranch,
        "Mumbai");
    expect(bankBranchDepositionBloc.bankBranchDepositionEntity.bankBranchCode,
        "MUM");

    final submitButton = find.byType(FilledButton, skipOffstage: false);
    expect(submitButton, findsOneWidget);

    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(
        find.byKey(BankBranchDepositionWidgetKeys.dialogKey), findsOneWidget);

    // Check ok button from dailog
    final okButton = find.text("Ok");
    expect(okButton, findsOneWidget);
  });

  testWidgets(
      "Bank Branch Deposition Screen - Get Failure after submiting deposition slips",
      (WidgetTester tester) async {
    bankBranchDepositionEntity.paymentMode = kDD;

    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionFailureApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListSuccessApi,
    );

    mmfslBranchListRepositoryImpl = MMFSLBranchListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      mffslBranchListApi: mockMmfslBranchListSuccessApi,
    );

    BankBranchDepositionBloc bankBranchDepositionBloc =
        BankBranchDepositionBloc(
            bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
            userBankListRepository: userBankListRepositoryImpl,
            mmfslBranchListRepository: mmfslBranchListRepositoryImpl,
            unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
            userInfoRepository: mockUserInfoRepositoryImpl,
            userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
            systemStatusManagerImp: mockSystemStatusManagerNoData);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<BankBranchDepositionBloc>(
        create: (_) => bankBranchDepositionBloc,
        child: BankBranchDepositionView(
            bankBranchDepositionEntity: bankBranchDepositionEntity),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    await tester.enterText(find.byType(TextFieldSearch), "MUM");

    await tester.pumpAndSettle();

    final bankBranchItem = find.byKey(ValueKey("search_list_detector_0"));
    await tester.tap(bankBranchItem, warnIfMissed: false);
    await tester.pumpAndSettle();

    final submitButton = find.byType(FilledButton, skipOffstage: false);
    expect(submitButton, findsOneWidget);

    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.byKey(BankBranchDepositionWidgetKeys.snackBar), findsOneWidget);
  });

  testWidgets(
      "Bank Branch Deposition Screen - Get Failure in Fetching user mapped accounts",
      (WidgetTester tester) async {
    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListFailureApi,
    );

    mmfslBranchListRepositoryImpl = MMFSLBranchListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      mffslBranchListApi: mockMmfslBranchListSuccessApi,
    );

    BankBranchDepositionBloc bankBranchDepositionBloc =
        BankBranchDepositionBloc(
            bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
            userBankListRepository: userBankListRepositoryImpl,
            mmfslBranchListRepository: mmfslBranchListRepositoryImpl,
            unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
            userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
            userInfoRepository: mockUserInfoRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<BankBranchDepositionBloc>(
        create: (_) => bankBranchDepositionBloc,
        child: BankBranchDepositionView(
            bankBranchDepositionEntity: bankBranchDepositionEntity),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    final placeOfDepositWidget =
        find.byType(PlaceOfDepositWidget, skipOffstage: false);
    expect(placeOfDepositWidget, findsOneWidget);

    final kBankButton = find.byType(Radio<String>).first;
    await tester.tap(kBankButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets("Bank Branch Deposition Screen -with Go Back Tap",
      (WidgetTester tester) async {
    // By default passing paymentMode to DD
    bankBranchDepositionEntity.paymentMode = kDD;

    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListSuccessApi,
    );

    mmfslBranchListRepositoryImpl = MMFSLBranchListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      mffslBranchListApi: mockMmfslBranchListSuccessApi,
    );

    BankBranchDepositionBloc bankBranchDepositionBloc =
        BankBranchDepositionBloc(
            bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
            userBankListRepository: userBankListRepositoryImpl,
            mmfslBranchListRepository: mmfslBranchListRepositoryImpl,
            unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
            userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
            userInfoRepository: mockUserInfoRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<BankBranchDepositionBloc>(
        create: (_) => bankBranchDepositionBloc,
        child: BankBranchDepositionView(
          bankBranchDepositionEntity: bankBranchDepositionEntity,
          bankBranchDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    final backButton = find.byKey(BankBranchDepositionWidgetKeys.backButton);
    await tester.tap(backButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPop(any(), any()));

    // By default passing paymentMode to Cash
    bankBranchDepositionEntity.paymentMode = kCash;
  });
}
