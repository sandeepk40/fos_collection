import "package:database/user/user_account_database_connector.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/bloc/bank_branch_deposition_bloc.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/bank_branch_deposition_key_value_widget.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/place_of_deposit_widget.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/searchable_drop_down_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "package:fos_collection/features/widgets/custom_dialog_box_widget.dart";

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

void main() {
  late BankBranchDepositionRepositoryImpl bankBranchDepositionRepositoryImpl;
  late UnDepositedPaymentsRepositoryImpl unDepositedPaymentsRepositoryImpl;
  late MockBankBranchDepositionSuccessApi mockBankBranchDepositionSuccessApi;
  late MockBankBranchDepositionFailureApi mockBankBranchDepositionFailureApi;
  late MockBankBranchDepositionSuccessApi
      mockBankBranchDepositionBusinessSuccessApi;
  late MockBankBranchDepositionFailureApi
      mockBankBranchDepositionBusinessFailureApi;
  late MockUnDepositedPaymentsApi mockUnDepositedPaymentsApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBankBranchDepositionActions mockActions;
  late MockSystemStatusManagerNoData mockSystemStatusManagerNoData;
  late MockSystemStatusManagerData mockSystemStatusManagerData;
  late MockUnDepositedPaymentsDbDataSource mockUnDepositedPaymentsDbDataSource;
  late UserInfoRepositoryImpl mockUserInfoRepositoryImpl;
  late UserAccountDatabaseConnector mockUserInfoDataDBSource;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockActions = MockBankBranchDepositionActions();
    mockBankBranchDepositionSuccessApi = MockBankBranchDepositionSuccessApi();
    mockBankBranchDepositionFailureApi = MockBankBranchDepositionFailureApi();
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

  testWidgets("Bank Branch Deposition Screen - Initial Setup with Go Back Tap",
      (WidgetTester tester) async {
    // By default passing paymentMode to DD
    bankBranchDepositionEntity.paymentMode = kDD;

    mockUserInfoRepositoryImpl = UserInfoRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        userInfoApi: MockUserInfoApi(MockDio()),
        userAccountDatabaseConnector: mockUserInfoDataDBSource);

    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
      bankBranchDepositionBusinessApi:
          mockBankBranchDepositionBusinessSuccessApi,
    );

    BankBranchDepositionBloc bankBranchDepositionBloc =
        BankBranchDepositionBloc(
            bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
            unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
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

    // Check initial key value widget available
    expect(find.byType(BankBranchDepositionKeyValueWidget, skipOffstage: false),
        findsWidgets);
    // Check initial place of deposit widget is available
    expect(
        find.byType(PlaceOfDepositWidget, skipOffstage: false), findsOneWidget);

    final backButton = find.byKey(BankBranchDepositionWidgetKeys.backButton);
    await tester.tap(backButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    // verify(() => mockNavigatorObserver.didPop(any(), any()));

    // By default passing paymentMode to Cash
    bankBranchDepositionEntity.paymentMode = kCash;
  });

  // TODO: As discussed will update all test cases later on

  // testWidgets(
  //     "Bank Branch Deposition Screen - Initial Setup with Kabab Menu Click",
  //     (WidgetTester tester) async {
  //   bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
  //     networkInfo: MockNetworkConnectivityInfo(),
  //     bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
  //     bankBranchDepositionBusinessApi:
  //         mockBankBranchDepositionBusinessSuccessApi,
  //   );
  //
  //   BankBranchDepositionBloc bankBranchDepositionBloc =
  //       BankBranchDepositionBloc(
  //           bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
  //           unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
  //           userInfoRepository: mockUserInfoRepositoryImpl);
  //   mockNavigatorObserver = MockNavigatorObserver();
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     mockObserver: mockNavigatorObserver,
  //     childWidget: BlocProvider<BankBranchDepositionBloc>(
  //       create: (_) => bankBranchDepositionBloc,
  //       child: BankBranchDepositionView(
  //         bankBranchDepositionEntity: bankBranchDepositionEntity,
  //         bankBranchDepositionActions: mockActions,
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //
  //   // Check kebab menu button widget is available
  //   final kebabMenu = find.byType(kebabMenuButton);
  //   expect(kebabMenu, findsOneWidget);
  //
  //   // Click on kebabMenu
  //   await tester.tap(kebabMenu);
  //   await tester.pumpAndSettle();
  //
  //   //TODO Sanjay Fix it
  //   // final helpDeskMenu = find.text("Helpdesk").first;
  //   // await tester.tap(helpDeskMenu);
  //   // await tester.pumpAndSettle();
  //   // verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
  //   // expect(find.byType(Container), findsOneWidget);
  //   // mockNavigatorObserver.navigator?.pop();
  //   // collectionGlobalNavigatorKey.currentState?.pop();
  //   // verify(() => mockNavigatorObserver.didPop(any(), raiseATicketScreen));
  //   // expect(BankBranchDepositionScreen, findsOneWidget);
  // });

  // testWidgets("Bank Branch Deposition Screen - Select Place of Deposit Bank",
  //     (WidgetTester tester) async {
  //   bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
  //     networkInfo: MockNetworkConnectivityInfo(),
  //     bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
  //     bankBranchDepositionBusinessApi:
  //         mockBankBranchDepositionBusinessSuccessApi,
  //   );
  //
  //   BankBranchDepositionBloc bankBranchDepositionBloc =
  //       BankBranchDepositionBloc(
  //           bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
  //           unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
  //           userInfoRepository: mockUserInfoRepositoryImpl);
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<BankBranchDepositionBloc>(
  //       create: (_) => bankBranchDepositionBloc,
  //       child: BankBranchDepositionView(
  //           bankBranchDepositionEntity: bankBranchDepositionEntity),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //
  //   // Select Bank for Place of Deposit Radio Buttons
  //   final placeOfDepositWidget =
  //       find.byType(PlaceOfDepositWidget, skipOffstage: false);
  //   expect(placeOfDepositWidget, findsOneWidget);
  //
  //   final kBankButton = find.byType(Radio<String>).first;
  //   await tester.tap(kBankButton, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //
  //   expect(
  //       bankBranchDepositionBloc.bankBranchDepositionEntity.placeOfDepositType,
  //       PlaceOfDepositType.bank);
  //
  //   // Check Bank dropdown
  //   final dropDownWidget = find.byKey(Key("FC_BankAccount"));
  //   expect(dropDownWidget, findsOneWidget);
  //   expect(find.byKey(BankBranchDepositionWidgetKeys.ackSlip), findsOneWidget);
  //
  //   // Tap on Bank dropdown
  //   await tester.tap(dropDownWidget, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //
  //   await tester.tap(find.text("SBI-AMRAVATI-CURR. 01000005997"),
  //       warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //
  //   expect(
  //       bankBranchDepositionBloc
  //           .bankBranchDepositionEntity.selectedBankDetail?.branchName,
  //       "SBI-AMRAVATI-CURR. 01000005997");
  //
  //   /*
  //   // TODO: Image Capture Add Button Click
  //   final addAckSlipButton = find.byKey(ValueKey("onEmptyImageCapture"));
  //   expect(addAckSlipButton, findsOneWidget);
  //
  //   await tester.tap(addAckSlipButton, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   */
  // });

  // testWidgets(
  //     "Bank Branch Deposition Screen - Get Failure in Fetching user mapped accounts",
  //     (WidgetTester tester) async {
  //   bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
  //     networkInfo: MockNetworkConnectivityInfo(),
  //     bankBranchDepositionApi: mockBankBranchDepositionFailureApi,
  //   );
  //
  //   BankBranchDepositionBloc bankBranchDepositionBloc =
  //       BankBranchDepositionBloc(
  //           bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
  //           unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
  //           userInfoRepository: mockUserInfoRepositoryImpl);
  //   mockNavigatorObserver = MockNavigatorObserver();
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     mockObserver: mockNavigatorObserver,
  //     childWidget: BlocProvider<BankBranchDepositionBloc>(
  //       create: (_) => bankBranchDepositionBloc,
  //       child: BankBranchDepositionView(
  //           bankBranchDepositionEntity: bankBranchDepositionEntity),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //
  //   expect(find.byKey(ValueKey("snackbarview_bank_branch_deposition")),
  //       findsOneWidget);
  // });

  // testWidgets(
  //     "Bank Branch Deposition Screen - Select Place of Deposit MMFSL Branch",
  //     (WidgetTester tester) async {
  //   bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
  //     networkInfo: MockNetworkConnectivityInfo(),
  //     bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
  //   );
  //
  //   mockNavigatorObserver = MockNavigatorObserver();
  //
  //   BankBranchDepositionBloc bankBranchDepositionBloc =
  //       BankBranchDepositionBloc(
  //           bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
  //           unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
  //           systemStatusManagerImp: mockSystemStatusManagerNoData,
  //           userInfoRepository: mockUserInfoRepositoryImpl);
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     mockObserver: mockNavigatorObserver,
  //     childWidget: BlocProvider<BankBranchDepositionBloc>(
  //       create: (_) => bankBranchDepositionBloc,
  //       child: BankBranchDepositionView(
  //         bankBranchDepositionEntity: bankBranchDepositionEntity,
  //         bankBranchDepositionActions: mockActions,
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //
  //   // Select Bank for Place of Deposit Radio Buttons
  //   final placeOfDepositWidget =
  //       find.byType(PlaceOfDepositWidget, skipOffstage: false);
  //   expect(placeOfDepositWidget, findsOneWidget);
  //
  //   // Tap on MMFSL Branch Radio Button
  //   final kMMFSLButton = find.byType(Radio<String>).last;
  //   await tester.tap(kMMFSLButton, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //
  //   // Check MMFSL Branch set to placeOfDepositType
  //   expect(
  //       bankBranchDepositionBloc.bankBranchDepositionEntity.placeOfDepositType,
  //       PlaceOfDepositType.mmfslBranch);
  //
  //   // Check Bank dropdown
  //   expect(find.byType(TextFieldSearch), findsOneWidget);
  //
  //   // Enter search Text
  //   await tester.enterText(find.byType(TextFieldSearch), "M");
  //
  //   // Clear the search textfield
  //   await tester.tap(find.byKey(ValueKey("textfield_search_clear")),
  //       warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //
  //   // Search with MUM
  //   await tester.enterText(find.byType(TextFieldSearch), "MU");
  //   await tester.enterText(find.byType(TextFieldSearch), "MUM");
  //
  //   // Check listBankMasterDB and listBankBranchAndCode is not empty
  //   expect(
  //       bankBranchDepositionBloc
  //           .bankBranchDepositionEntity.listMMFSLBranchDetailEntity,
  //       isNotEmpty);
  //   expect(
  //       bankBranchDepositionBloc
  //           .bankBranchDepositionEntity.listBankBranchAndCode,
  //       isNotEmpty);
  //   await tester.pumpAndSettle();
  //
  //   // Select the first search result
  //   final bankBranchItem = find.byKey(ValueKey("search_list_detector_0"));
  //   await tester.tap(bankBranchItem, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //
  //   expect(bankBranchDepositionBloc.bankBranchDepositionEntity.bankBranch,
  //       "MUMBAI BRANCH");
  //   expect(bankBranchDepositionBloc.bankBranchDepositionEntity.bankBranchCode,
  //       "10013362");
  //
  //   final submitButton = find.byType(FilledButton, skipOffstage: false);
  //   expect(submitButton, findsOneWidget);
  //
  //   // Tap on Submit button
  //   await tester.tap(submitButton, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   expect(find.byType(CustomDialogBoxWidget), findsOneWidget);
  //
  //   // Check ok button from dailog
  //   final okButton = find.text("Ok");
  //   expect(okButton, findsOneWidget);
  //
  //   // Tap on Ok button from dialog
  //   await tester.tap(okButton, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   verify(() => mockNavigatorObserver.didPop(any(), any()));
  //   verify(() => mockNavigatorObserver.didPush(viewPayInSlipScreen, any()));
  //   expect(find.byType(Container), findsOneWidget);
  // });

  // testWidgets(
  //     "Bank Branch Deposition Screen - Get Failure after submiting deposition slips",
  //     (WidgetTester tester) async {
  //   bankBranchDepositionEntity.paymentMode = kDD;
  //
  //   bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
  //     networkInfo: MockNetworkConnectivityInfo(),
  //     bankBranchDepositionApi: mockBankBranchDepositionFailureApi,
  //   );
  //
  //   mockNavigatorObserver = MockNavigatorObserver();
  //
  //   BankBranchDepositionBloc bankBranchDepositionBloc =
  //       BankBranchDepositionBloc(
  //           bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
  //           unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
  //           userInfoRepository: mockUserInfoRepositoryImpl);
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     mockObserver: mockNavigatorObserver,
  //     childWidget: BlocProvider<BankBranchDepositionBloc>(
  //       create: (_) => bankBranchDepositionBloc,
  //       child: BankBranchDepositionView(
  //           bankBranchDepositionEntity: bankBranchDepositionEntity),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //
  //   await tester.enterText(find.byType(TextFieldSearch), "MU");
  //   await tester.enterText(find.byType(TextFieldSearch), "MUM");
  //   await tester.pumpAndSettle();
  //
  //   final bankBranchItem = find.byKey(ValueKey("search_list_detector_0"));
  //   await tester.tap(bankBranchItem, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //
  //   final submitButton = find.byType(FilledButton, skipOffstage: false);
  //   expect(submitButton, findsOneWidget);
  //
  //   // Tap on Submit button
  //   await tester.tap(submitButton, warnIfMissed: false);
  //   await tester.pumpAndSettle();
  // });
}
