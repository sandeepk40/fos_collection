import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/mmfsl_branch_list_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/user_bank_list_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/bank_branch_ack_pis_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/bloc/bank_branch_deposition_bloc.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/place_of_deposit_widget.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";

import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_bank_branch_deposition_remote_data_source.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {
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

  late MockMmfslBranchListSuccessApi mockMmfslBranchListSuccessApi;
  late MockUserBankListSuccessApi mockUserBankListSuccessApi;
  late MockUserBankListFailureApi mockUserBankListFailureApi;

  late MockUnDepositedPaymentsApi mockUnDepositedPaymentsApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBankBranchDepositionActions mockActions;
  late MockSystemStatusManagerNoData mockSystemStatusManagerNoData;
  late MockUnDepositedPaymentsDbDataSource mockUnDepositedPaymentsDbDataSource;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockActions = MockBankBranchDepositionActions();
    mockBankBranchDepositionSuccessApi = MockBankBranchDepositionSuccessApi();
    mockBankBranchDepositionFailureApi = MockBankBranchDepositionFailureApi();
    mockMmfslBranchListSuccessApi = MockMmfslBranchListSuccessApi();
    mockUserBankListFailureApi = MockUserBankListFailureApi();
    mockUserBankListSuccessApi = MockUserBankListSuccessApi();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    mockSystemStatusManagerNoData = MockSystemStatusManagerNoData();
    mockUnDepositedPaymentsDbDataSource = MockUnDepositedPaymentsDbDataSource();
    mockUnDepositedPaymentsApi = MockUnDepositedPaymentsApi();
    unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: mockUnDepositedPaymentsApi,
        dataSource: mockUnDepositedPaymentsDbDataSource);
  });

  testWidgets("Bank Branch Deposition Screen - Select Place of Deposit Bank",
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
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
    );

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

    // TODO: Image Capture Add Button Click
    final addAckSlipButton = find.byKey(ValueKey("onEmptyImageCapture"));
    expect(addAckSlipButton, findsOneWidget);
    bankBranchDepositionBloc.add(SelectAcknowledgmentSlipEvent(0,
        selectedAcknowledgmentSlipImage: xFile));
    await tester.pumpAndSettle();

    final ackSlipCard = find.byKey(BankBranchDepositionWidgetKeys.ackSlip);
    final kebabMenu = find.descendant(
      of: ackSlipCard,
      matching: find.byIcon(FOSIcons.kebab_menu),
    );
    expect(kebabMenu, findsWidgets);

    await tester.tap(kebabMenu.last);
    await tester.pumpAndSettle();

    await tester.tap(find.text("Delete"), warnIfMissed: false);
    await tester.pumpAndSettle();

    // Again Select the same image
    bankBranchDepositionBloc.add(SelectAcknowledgmentSlipEvent(0,
        selectedAcknowledgmentSlipImage: xFile));
    await tester.pumpAndSettle();

    // Check Bank dropdown
    final dropDownWidget = find.byKey(Key("FC_BankAccount"));
    expect(dropDownWidget, findsOneWidget);

    // Tap on Bank dropdown
    await tester.tap(dropDownWidget, warnIfMissed: false);
    await tester.pumpAndSettle();

    await tester.tap(find.text("SBI-AMRAVATI-CURR. 01000005997"),
        warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(
        bankBranchDepositionBloc
            .bankBranchDepositionEntity.selectedBankDetailEntity?.branchName,
        "SBI-AMRAVATI-CURR. 01000005997");
    expect(bankBranchDepositionBloc.state.isSubmitEnable, true);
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

    await tester.pumpAndSettle();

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
    );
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
    );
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

  void addRectificationVariables() {
    bankBranchDepositionEntity.isRectify = true;
    bankBranchDepositionEntity.placeOfDepositType = PlaceOfDepositType.bank;
    bankBranchDepositionEntity.reason = "Short Amount Submitted";
    bankBranchDepositionEntity.reasonType = kShortAmountSubmitted;
    bankBranchDepositionEntity.listAckPisEntity = [
      AckPisEntity(
        acknowledgementSlip: ackSlipImageBase64,
        acknowledgementSlipName: "Sample_Test_Image.png",
        ackIndex: "12",
      )
    ];
    bankBranchDepositionEntity.selectedBankDetailEntity =
        MappedBankDetailEntity(
      branchName: "SBI-AMRAVATI-CURR. 01000005997",
      tcCode: "SBA",
      branchKey: "1124",
    );
  }

  testWidgets("Bank Branch Deposition Screen - With Rectification Flow",
      (WidgetTester tester) async {
    addRectificationVariables();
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
      systemStatusManagerImp: mockSystemStatusManagerNoData,
    );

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

    expect(
        bankBranchDepositionBloc.bankBranchDepositionEntity.placeOfDepositType,
        PlaceOfDepositType.bank);

    // TODO: Image Capture Add Button Click
    final ackSlipCard = find.byKey(BankBranchDepositionWidgetKeys.ackSlip);
    final kebabMenu = find.descendant(
      of: ackSlipCard,
      matching: find.byIcon(FOSIcons.kebab_menu),
    );
    expect(kebabMenu, findsWidgets);

    await tester.tap(kebabMenu.last);
    await tester.pumpAndSettle();

    await tester.tap(find.text("Delete"), warnIfMissed: false);
    await tester.pumpAndSettle();

    // Select the same image
    bankBranchDepositionBloc.add(SelectAcknowledgmentSlipEvent(0,
        selectedAcknowledgmentSlipImage: xFile));
    await tester.pumpAndSettle();

    // Check Bank dropdown
    final dropDownWidget = find.byKey(Key("FC_BankAccount"));
    expect(dropDownWidget, findsOneWidget);

    expect(bankBranchDepositionBloc.state.isSubmitEnable, true);

    InkWell inkWellButton() => find
        .byKey(BankBranchDepositionWidgetKeys.addAckCardWidget)
        .evaluate()
        .first
        .widget as InkWell;

    inkWellButton().onTap!();
    await tester.pumpAndSettle();

    // Again Select the image
    bankBranchDepositionBloc.add(SelectAcknowledgmentSlipEvent(1,
        selectedAcknowledgmentSlipImage: xFile));
    await tester.pumpAndSettle();

    expect(bankBranchDepositionBloc.state.isSubmitEnable, true);

    final submitButton = find.text("Submit");
    expect(submitButton, findsOneWidget);

    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(
        find.byKey(BankBranchDepositionWidgetKeys.dialogKey), findsOneWidget);

    // Check ok button from dailog
    final okButton = find.text("Ok");
    expect(okButton, findsOneWidget);
    await tester.tap(okButton, warnIfMissed: false);
  });

  testWidgets(
      "Bank Branch Deposition Screen - Select Place of Deposit Bank Failure",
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
    );
    BankBranchDepositionEntity bankBranchDepositionEntity =
        BankBranchDepositionEntity(
      payInSlipNo: "10000560120231221135119",
      paymentMode: "CASH",
      totalNoOfReceipts: 4,
      payInSlipAmount: 50000,
      latitude: "37.00043",
      longitude: "-172.4372",
      receiptDetails: [
        ReceiptDataEntity(
          accountType: "FINNONE",
          branch: "SBI",
          customerName: "Sanjay",
          hpaNo: "A1",
          receiptAmount: 50000,
          receiptDate: "2020-02-02",
          receiptNo: "5550000000927",
        ),
      ],
    );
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
    await tester.ensureVisible(kBankButton);
    await tester.tap(kBankButton);
    await tester.pumpAndSettle();
    expect(find.byKey(BankBranchDepositionWidgetKeys.snackBar), findsOneWidget);
  });
}
