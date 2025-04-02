import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/components/no_data_found_widget.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "package:fos_collection/features/deposition/pis_details/data/repository_imp/pis_details_repository_impl.dart";
import "package:fos_collection/features/deposition/pis_details/domain/entities/pis_details_entity.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/bloc/pis_details_bloc.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/ui/pis_details_screen.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/repository_imp/rectify_pis_repository_impl.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/domain/enitities/rectify_pis_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/payment_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/deposition_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/unbatched_deposition_screen.dart";
import "package:fos_collection/features/widgets/custom_dialog_box_widget.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:visibility_detector/visibility_detector.dart";
import "../../../../claims/add_claims/presentation/ui/add_claims_screen_test.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../pis_details/mock_data/mock_pis_details_screen_api.dart";
import "../../mock_data/mock_unbatched_deposition_api.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

class MockDepositionPaymentSuccessApi extends Mock
    implements DepositionPaymentApi {}

class MockDepositionPaymentWithRejectedPisSuccessApi extends Mock
    implements DepositionPaymentApi {}

class MockUnBatchedDepositionEmptyResponseApi extends Mock
    implements DepositionPaymentApi {}

class MockDepositionPaymentFailureApi extends Mock
    implements DepositionPaymentApi {}

class MockCreatePayInSlipApi extends Mock implements CreatePayInSlipApi {}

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

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockConnectivityHelperImpl extends Mock
    implements ConnectivityHelperImpl {}

class MockLocationHelperImpl extends Mock implements LocationHelperImpl {}

class MockDateTimeHelperImpl extends Mock implements DateTimeHelperImpl {}

class MockCreatePISRectifyPisListSuccessApi extends Mock
    implements CreatePayInSlipApi {
  CreatePayInSlipRequestModel createPayInSlipRequestModel =
      CreatePayInSlipRequestModel(paymentMode: "Cash", paymentCollections: [
    PaymentCollections(
      receiptNo: "1004260261",
      hpaNO: "6564049",
      receiptAmount: 10000,
      receiptDate: "2023-12-19",
      customerName: "Anjali Shah",
      accountType: "FINNONE",
      branch: "JNP",
    )
  ]);
  @override
  Future<CreatePayInSlipResponseModel> createPayInSlipService(
      {required CreatePayInSlipRequestModel
          createPayInSlipRequestModel}) async {
    return Future.value(
      CreatePayInSlipResponseModel(
        status: "success",
        data: Data(
          payInSlipNo: ["75628889423937490"],
          message: "Please resolve the conflicting receipts to proceed",
        ),
      ),
    );
  }
}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

void main() {
  late MockCreatePayInSlipApi mockCreatePayInSlipApi;
  late DepositionRepositoryImpl depositionRepositoryImpl;
  late CreatePayInSlipRepositoryImpl createPayInSlipRepositoryImpl;
  late PISDetailsRepositoryImpl pisDetailsRepository;
  late RectifyPisRepositoryImpl rectifyPisRepository;
  late PISDetailsBloc pisDetailsBloc;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockUnbatchedDepositionActions mockActions;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockDepositionPaymentSuccessApi mockDepositionPaymentSuccessApi;
  late MockDepositionPaymentWithRejectedPisSuccessApi
      mockDepositionPaymentWithRejectedPisSuccessApi;
  late MockUnBatchedDepositionEmptyResponseApi
      mockUnBatchedDepositionEmptyResponseApi;
  late MockDepositionPaymentFailureApi mockDepositionPaymentFailureApi;
  late MockPISDetailsCreatedSuccessApi mockPisDetailsCreatedSuccessApi;
  late MockRectifyPisSuccessApi mockRectifyPisSuccessApi;

  PISDetailsEntity pisDetailsEntity = PISDetailsEntity(
    payInSlipNo: "F-100005825010624105607",
    reason: "excess amount submitted",
    reasonType: "EXCESS_AMOUNT_SUBMITTED",
    paymentMode: "CASH",
    status: "REJECTED",
    totalAmount: 10000,
    placeOfDeposit: "",
    pisCreationDate: "",
    bankDetailEntity:
        MappedBankDetailEntity(tcCode: "", branchName: "", branchKey: ""),
    branchCode: "",
    branchName: "",
    isCashCollectedOffline: false,
    receiptDataEntity: [
      ReceiptDataEntity(
          status: "",
          accountType: "FINONE",
          receiptNo: "123434",
          receiptAmount: 10000,
          receiptDate: "",
          customerName: "",
          branch: "",
          hpaNo: ""),
    ],
    tcCode: "",
  );
  RectifyPisEntity rectifyPisEntity = RectifyPisEntity(
    totalCashReceiptsToRectify: 20000000,
    currentPisReceiptsEntity: [
      ReceiptDataEntity(
          receiptNo: "1004260265",
          hpaNo: "6564053",
          receiptAmount: 10000,
          receiptDate: "19 Jun 2023",
          customerName: "Rohan Pulgaonkar",
          accountType: "FINNONE",
          branch: "JNP",
          paymentMode: "CASH",
          hasError: false,
          isSelected: true)
    ],
    pisDetailsEntityList: [
      PISDetailsEntity(
        payInSlipNo: "F-100005825010624105607",
        reason: "excess amount submitted",
        reasonType: "EXCESS_AMOUNT_SUBMITTED",
        paymentMode: "CASH",
        status: "REJECTED",
        totalAmount: 10000,
        placeOfDeposit: "",
        pisCreationDate: "",
        bankDetailEntity:
            MappedBankDetailEntity(tcCode: "", branchName: "", branchKey: ""),
        branchCode: "",
        branchName: "",
        isCashCollectedOffline: false,
        receiptDataEntity: [
          ReceiptDataEntity(
              status: "",
              accountType: "FINONE",
              receiptNo: "123434",
              receiptAmount: 10000,
              receiptDate: "",
              customerName: "",
              branch: "",
              hpaNo: ""),
        ],
        tcCode: "",
      )
    ],
    unBatchedPaymentEntity: UnBatchedPaymentEntity(
      selectedFilterType: DepositionChipFilterType.cash,
      cashListDetails: UnBatchedPaymentTypeEntity(
        paymentTypeList: [
          ReceiptDataEntity(
              receiptNo: "1004260261",
              hpaNo: "6564049",
              receiptAmount: 10000,
              receiptDate: "19 Jun 2023",
              customerName: "Anjali Shah",
              branch: "JNP",
              hasError: false)
        ],
        totalReceipts: 1,
        totalAmount: 10000,
      ),
      chequeListDetails: UnBatchedPaymentTypeEntity(
        paymentTypeList: [
          ReceiptDataEntity(
              receiptNo: "1004260264",
              hpaNo: "6564052",
              receiptAmount: 11000,
              receiptDate: "19 Jun 2023",
              customerName: "Amit Jha",
              branch: "JNP",
              hasError: true)
        ],
        totalReceipts: 1,
        totalAmount: 11000,
      ),
      dDListDetails: UnBatchedPaymentTypeEntity(
        paymentTypeList: [
          ReceiptDataEntity(
              receiptNo: "1004260265",
              hpaNo: "6564053",
              receiptAmount: 25000,
              receiptDate: "19 Jun 2023",
              customerName: "Rohan Pulgaonkar",
              branch: "JNP",
              hasError: false)
        ],
        totalReceipts: 1,
        totalAmount: 25000000,
      ),
    ),
  );

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    VisibilityDetectorController.instance.updateInterval = Duration.zero;

    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockNavigatorObserver = MockNavigatorObserver();

    mockCreatePayInSlipApi = MockCreatePayInSlipApi();
    mockDepositionPaymentSuccessApi = MockDepositionPaymentSuccessApi();
    mockDepositionPaymentWithRejectedPisSuccessApi =
        MockDepositionPaymentWithRejectedPisSuccessApi();
    mockUnBatchedDepositionEmptyResponseApi =
        MockUnBatchedDepositionEmptyResponseApi();
    mockDepositionPaymentFailureApi = MockDepositionPaymentFailureApi();

    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockActions = MockUnbatchedDepositionActions();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
    mockRectifyPisSuccessApi = MockRectifyPisSuccessApi();
    mockPisDetailsCreatedSuccessApi = MockPISDetailsCreatedSuccessApi();
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    pisDetailsBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);
  });

  testWidgets("Deposition :UnBatched list View with Data with helpdesk Tap",
      (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //UnBatchedDepositionScreen
    expect(find.byType(DepositionScreen), findsWidgets);
    expect(find.byType(UnBatchedDepositionScreen), findsWidgets);

    await tester.tap(find.byType(kebabMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Helpdesk"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
  });

  testWidgets("Deposition :Rejected PIS with Data for rectification flow",
      (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentWithRejectedPisSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1440, 3120));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //DepositionScreen
    expect(find.byType(DepositionScreen), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    depositionBloc.emit(DepositionDataState(
        navigateTo: DepositionNavigatePage.rejectedPisPage,
        depositionState: DepositionStatus.unBatchedSuccess,
        rejectedPisDetailsEntity: pisDetailsEntity));

    await tester.pumpWidget(widget);
    expect(find.byType(PISDetailsScreen), findsOneWidget);

    depositionBloc.emit(DepositionDataState(
        depositionState: DepositionStatus.rectifyPisSuccess,
        rejectedPisDetailsEntity: pisDetailsEntity,
        rectifyPisEntity: rectifyPisEntity));
    await tester.pumpWidget(widget);

    expect(find.byKey(UnBatchedDepositionWidgetKeys.currentReceiptsView),
        findsWidgets);

    final checkbox = find.byType(Checkbox, skipOffstage: false);
    expect(checkbox, findsWidgets);

    await tester.tap(checkbox.at(1));
    await tester.pumpAndSettle();

    final confirmButton = find.byType(FilledButtonWidget);
    expect(confirmButton, findsOneWidget);
    await tester.ensureVisible(confirmButton);

    // Tap on Submit button
    await tester.tap(
      confirmButton,
    );
    await tester.pump();
    verify(
        () => mockNavigatorObserver.didPush(bankBranchDepositionScreen, any()));
  });

  testWidgets("Un Batched Screen Kebab menu ViewPayInSlipScreen tap",
      (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
      depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
      createPayInSlipRepo: createPayInSlipRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byType(kebabMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text("View all Pay-in Slips"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(viewPayInSlipScreen, any()));
  });

  testWidgets("Un Batched Screen Kebab menu Remove Reported Error tap",
      (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
      depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
      createPayInSlipRepo: createPayInSlipRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byType(kebabMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Remove Reported Error"));
    await tester.pumpAndSettle();
    verify(
        () => mockNavigatorObserver.didPush(onRemoveErrReceiptScreen, any()));
  });

  testWidgets("Un Batched Screen Kebab menu Cancel Pay-In Slips tap",
      (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
      depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
      createPayInSlipRepo: createPayInSlipRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byType(kebabMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Cancel Pay-In Slips"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(onCancelPisScreen, any()));
  });

  testWidgets("Un Batched Screen Kebab menu Report error on receipt tap",
      (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
      depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
      createPayInSlipRepo: createPayInSlipRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byType(kebabMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Report error on receipt"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(onReportErrorScreen, any()));
  });

  testWidgets("Deposition: Un Batched Screen success Empty List resp",
      (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionEmptyResponseApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    //UnBatchedDepositionScreen
    expect(find.byType(DepositionScreen), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(UnBatchedDepositionScreen), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    depositionBloc.emit(DepositionDataState(
        depositionState: DepositionStatus.unBatchedSuccess));
    await tester.pumpWidget(widget);
    expect(find.byType(NoDataFoundWidget), findsOneWidget);
  });

  testWidgets("Un Batched Screen In api failure", (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentFailureApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.text("Something went wrong !..."), findsWidgets);
  });

  testWidgets("UnBatched Confirm button tap", (WidgetTester tester) async {
    final MockCreatePISSuccessApi mockCreatePISSuccessApi =
        MockCreatePISSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePISSuccessApi,
    );

    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManagerImp: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1440, 3120));
    await tester.pumpAndSettle();
    expect(find.byType(DepositionScreen), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(UnBatchedDepositionScreen), findsOneWidget);
    await tester.pumpAndSettle();

    depositionBloc.emit(DepositionDataState(
        depositionState: DepositionStatus.unBatchedSuccess,
        unBatchedPaymentEntity: rectifyPisEntity.unBatchedPaymentEntity));
    await tester.pumpWidget(widget);

    final confirmButton = find.byType(FilledButtonWidget);
    expect(confirmButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(confirmButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    // expect(find.byKey(UnBatchedDepositionWidgetKeys.dialogKey), findsOneWidget);

    // final viewPISButton = find.text("View all Pay-in Slips");
    // expect(viewPISButton, findsOneWidget);
  });

  testWidgets("UnBatched Confirm button tap with rectify now with error dialog",
      (WidgetTester tester) async {
    final MockCreatePISRectifyPisSuccessApi mockCreatePISRectifyPisSuccessApi =
        MockCreatePISRectifyPisSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePISRectifyPisSuccessApi,
    );
    when(() => mockDepositionPaymentSuccessApi.fetchPaymentDepositionList())
        .thenAnswer((_) => Future.value(DepositionResponseModel(
              status: "success",
              depositionData: DepositionData(
                  unbatchedPayments: UnbatchedDepositionData(
                      cashOnlineList: [
                    ReceiptData(
                        receiptNo: "1004260261",
                        hpaNo: "6564049",
                        receiptAmount: 10000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Anjali Shah",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                      chequeList: [
                    ReceiptData(
                        receiptNo: "1004260263",
                        hpaNo: "6564051",
                        receiptAmount: 11000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rajnikant Gaikwad",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                      dDList: [
                    ReceiptData(
                        receiptNo: "1004260265",
                        hpaNo: "6564053",
                        receiptAmount: 25000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rohan Pulgaonkar",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                      totalChequeReceipts: 1,
                      totalChequeAmount: 11000,
                      totalOnlineCashAmount: 10000,
                      totalOnlineCashReceipts: 1,
                      totalDDAmount: 25000,
                      totalDDReceipts: 1)),
            )));

    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManagerImp: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1440, 3120));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(DepositionScreen), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(UnBatchedDepositionScreen), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    depositionBloc.emit(DepositionDataState(
        depositionState: DepositionStatus.unBatchedSuccess,
        isButtonEnable: true,
        unBatchedPaymentEntity: rectifyPisEntity.unBatchedPaymentEntity));
    await tester.pumpWidget(widget);
    final confirmButton = find.byType(FilledButtonWidget);
    expect(confirmButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(confirmButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.byKey(UnBatchedDepositionWidgetKeys.errorDialogKey),
        findsOneWidget);
    final rectifyButton = find.text("Rectify Now");
    expect(rectifyButton, findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
  });

  testWidgets(
      "UnBatched Confirm button tap with rectify now with success dialog",
      (WidgetTester tester) async {
    final MockCreatePISRectifyPisListSuccessApi
        mockCreatePISRectifyPisSuccessApi =
        MockCreatePISRectifyPisListSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePISRectifyPisSuccessApi,
    );
    when(() => mockDepositionPaymentSuccessApi.fetchPaymentDepositionList())
        .thenAnswer((_) => Future.value(DepositionResponseModel(
              status: "success",
              depositionData: DepositionData(
                  unbatchedPayments: UnbatchedDepositionData(
                      cashOnlineList: [
                    ReceiptData(
                        receiptNo: "1004260261",
                        hpaNo: "6564049",
                        receiptAmount: 10000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Anjali Shah",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                      chequeList: [
                    ReceiptData(
                        receiptNo: "1004260263",
                        hpaNo: "6564051",
                        receiptAmount: 11000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rajnikant Gaikwad",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                      dDList: [
                    ReceiptData(
                        receiptNo: "1004260265",
                        hpaNo: "6564053",
                        receiptAmount: 25000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rohan Pulgaonkar",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                      totalChequeReceipts: 1,
                      totalChequeAmount: 11000,
                      totalOnlineCashAmount: 10000,
                      totalOnlineCashReceipts: 1,
                      totalDDAmount: 25000,
                      totalDDReceipts: 1)),
            )));

    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManagerImp: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1440, 3120));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(DepositionScreen), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(UnBatchedDepositionScreen), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    depositionBloc.emit(DepositionDataState(
        depositionState: DepositionStatus.unBatchedSuccess,
        isButtonEnable: true,
        unBatchedPaymentEntity: rectifyPisEntity.unBatchedPaymentEntity));
    await tester.pumpWidget(widget);
    final confirmButton = find.byType(FilledButtonWidget);
    expect(confirmButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(confirmButton, warnIfMissed: false);
    find.byType(CustomDialogBoxWidget);
    await tester.pumpAndSettle();
    await tester.tap(find.text("Deposit pay-in slip"));

    // await tester.pumpAndSettle();

    // BankBranchDepositionBloc bankBranchDepositionBloc =
    //     BankBranchDepositionBloc(
    //   bankBranchDepositionRepository: BankBranchDepositionRepositoryImpl(
    //     networkInfo: MockNetworkConnectivityInfo(),
    //     bankBranchDepositionApi: MockBankBranchDepositionSuccessApi(),
    //   ),
    //   userBankListRepository: UserBankListRepositoryImpl(
    //     networkInfo: MockNetworkConnectivityInfo(),
    //     userBankListApi: MockUserBankListSuccessApi(),
    //   ),
    //   mmfslBranchListRepository: MMFSLBranchListRepositoryImpl(
    //     networkInfo: MockNetworkConnectivityInfo(),
    //     mffslBranchListApi: MockMmfslBranchListSuccessApi(),
    //   ),
    //   unDepositedPaymentsRepository: UnDepositedPaymentsRepositoryImpl(
    //       networkInfo: MockNetworkConnectivityInfo(),
    //       unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
    //       dataSource: MockUnDepositedPaymentsDbDataSource()),
    //   userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
    // );

    // final TestableWidgetWrapper widget1 = TestableWidgetWrapper(
    //   childWidget: BlocProvider<BankBranchDepositionBloc>(
    //     create: (_) => bankBranchDepositionBloc,
    //     child: BankBranchDepositionView(
    //         bankBranchDepositionEntity: bankBranchDepositionEntity),
    //   ),
    // );
    // await tester.pumpWidget(widget1);
    // await tester.binding.setSurfaceSize(Size(1064, 768));
    // await tester.pump();
    // await tester.pumpAndSettle();

    // depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
  });

  testWidgets("UnBatched select chip filter selected",
      (WidgetTester tester) async {
    final MockCreatePISSuccessApi mockCreatePISSuccessApi =
        MockCreatePISSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePISSuccessApi,
    );

    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManagerImp: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1440, 3120));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(DepositionScreen), findsWidgets);
    expect(find.byType(UnBatchedDepositionScreen), findsWidgets);
  });

  testWidgets("Deposition mode issue", (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        systemStatusManagerImp:
            MockRecordPtpSystemStatusManagerDataWithOption(),
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    depositionBloc.add(FromRectifyClickEvent(
        rectifyPisEntity: rectifyPisEntity,
        pisDetailsEntity: pisDetailsEntity));
    await tester.pumpAndSettle();
  });

  testWidgets("Deposition", (WidgetTester tester) async {
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockDepositionPaymentSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePayInSlipApi,
    );
    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        systemStatusManagerImp:
            MockRecordPtpSystemStatusManagerDataWithOption(),
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: DepositionScreen(
          actions: mockActions,
          pisDetailsBloc: pisDetailsBloc,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    depositionBloc.add(OnTapDepositionChipFilterTypeEvent(
        depositionChipFilterType: DepositionChipFilterType.cash));
    depositionBloc.add(SelectManuallyReceiptsEvent(
        index: 0, rectifyReceiptType: RectifyReceiptType.unBatchedReceipt));
    depositionBloc.add(DepositionResetDataEvent());
  });
}
