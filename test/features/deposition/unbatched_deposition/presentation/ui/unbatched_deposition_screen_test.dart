import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/components/no_data_found_widget.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
// import "package:fos_collection/features/deposition/common/components/chip_filter_list_widget.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/payment_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/components/receipts_with_error_widget.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/unbatched_deposition_screen.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:visibility_detector/visibility_detector.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_unbatched_deposition_api.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

class MockUnBatchedDepositionApi extends Mock implements DepositionPaymentApi {}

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

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

void main() {
  late MockCreatePayInSlipApi mockCreatePayInSlipApi;
  late DepositionRepositoryImpl depositionRepositoryImpl;
  late CreatePayInSlipRepositoryImpl createPayInSlipRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockUnbatchedDepositionActions mockActions;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    VisibilityDetectorController.instance.updateInterval = Duration.zero;

    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockCreatePayInSlipApi = MockCreatePayInSlipApi();
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockActions = MockUnbatchedDepositionActions();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
  });

  testWidgets("Un Batched list View with Data", (WidgetTester tester) async {
    final MockUnBatchedDepositionSuccessApi mockUnBatchedDepositionSuccessApi =
        MockUnBatchedDepositionSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionSuccessApi,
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

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          unbatchedDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //UnBatchedDepositionScreen
    expect(find.byType(UnBatchedDepositionScreen), findsWidgets);
    // TODO: Ashvinee please fix this issue
    /*expect(find.byType(ApplicationChipWidget<DepositionChipFilterType>),
        findsWidgets);*/

    await tester.tap(find.byType(kebabMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Helpdesk"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
  });

  testWidgets("Un Batched Screen Kebab menu ViewPayInSlipScreen tap",
      (WidgetTester tester) async {
    final MockUnBatchedDepositionSuccessApi mockUnBatchedDepositionSuccessApi =
        MockUnBatchedDepositionSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionSuccessApi,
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

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          unbatchedDepositionActions: mockActions,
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

  testWidgets("Un Batched Screen success Empty List resp",
      (WidgetTester tester) async {
    final MockUnBatchedDepositionEmptyResponseApi
        mockUnBatchedDepositionSuccessApi =
        MockUnBatchedDepositionEmptyResponseApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionSuccessApi,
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

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          unbatchedDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    // TODO: Ashvinee please fix this issue
    /*expect(find.byType(NoDataFoundWidget), findsOneWidget);*/
  });
  testWidgets("Un Batched Screen In api failure", (WidgetTester tester) async {
    final MockUnBatchedDepositionFailureApi mockUnBatchedDepositionFailureApi =
        MockUnBatchedDepositionFailureApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionFailureApi,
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

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          unbatchedDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.text("Something went wrong !..."), findsWidgets);
  });

  testWidgets("UnBatched FilledButtonWidget tap", (WidgetTester tester) async {
    final MockUnBatchedDepositionSuccessApi mockUnBatchedDepositionSuccessApi =
        MockUnBatchedDepositionSuccessApi();
    final MockCreatePISSuccessApi mockCreatePISSuccessApi =
        MockCreatePISSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionSuccessApi,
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

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          unbatchedDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    // TODO: Ashvinee please fix this issue
    /*final submitButton = find.byType(FilledButtonWidget, skipOffstage: false);
    expect(submitButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byKey(UnBatchedDepositionWidgetKeys.dialogKey), findsOneWidget);

    final viewPISButton = find.text("View all Pay-in Slips");
    expect(viewPISButton, findsOneWidget);*/
  });

  testWidgets("UnBatched FilledButtonWidget tap with status error",
      (WidgetTester tester) async {
    final MockUnBatchedDepositionSuccessApi mockUnBatchedDepositionSuccessApi =
        MockUnBatchedDepositionSuccessApi();
    final MockCreatePISSuccessApi mockCreatePISSuccessApi =
        MockCreatePISSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionSuccessApi,
    );
    createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      createPayInSlipApi: mockCreatePISSuccessApi,
    );

    final DepositionBloc depositionBloc = DepositionBloc(
        depositionUnBatchedPaymentRepo: depositionRepositoryImpl,
        createPayInSlipRepo: createPayInSlipRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManagerImp: MockSystemStatusErrorManager());

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          unbatchedDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    // TODO: Ashvinee please fix this issue
    /*final submitButton = find.byType(FilledButtonWidget, skipOffstage: false);
    expect(submitButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.text("Please enable GPS to continue using the app"),
        findsOneWidget);*/
  });

  testWidgets("UnBatched select chip filter selected",
      (WidgetTester tester) async {
    final MockUnBatchedDepositionSuccessApi mockUnBatchedDepositionSuccessApi =
        MockUnBatchedDepositionSuccessApi();
    final MockCreatePISSuccessApi mockCreatePISSuccessApi =
        MockCreatePISSuccessApi();
    depositionRepositoryImpl = DepositionRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      depositionPaymentApi: mockUnBatchedDepositionSuccessApi,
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

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DepositionBloc>(
        create: (_) =>
            depositionBloc..add(GetDepositionUnBatchedPaymentsEvent()),
        child: UnBatchedDepositionScreen(
          unbatchedDepositionActions: mockActions,
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    // TODO: Ashvinee please fix this issue
    /*expect(find.byType(ApplicationChipWidget<DepositionChipFilterType>),
        findsOneWidget);
    final chip = find.byType(ChoiceChip, skipOffstage: false);
    expect(chip, findsWidgets);

//for cheque button
    await tester.tap(chip.at(1));
    await tester.pumpAndSettle();

//for dd button
    await tester.tap(chip.at(2));
    await tester.pumpAndSettle();

//for Receipt with error button
    await tester.tap(chip.last);
    await tester.pumpAndSettle();

    expect(find.byType(ReceiptsWithErrorWidget), findsOneWidget);*/
//TODO - SANJAY FIX Below commented lines
//     await tester.tap(find.byType(kebabMenuButton));
//     await tester.pumpAndSettle();
//     await tester.tap(find.text("Helpdesk"));
//     await tester.pumpAndSettle();
//     verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
  });
}
