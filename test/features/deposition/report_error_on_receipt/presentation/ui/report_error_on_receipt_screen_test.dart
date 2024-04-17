import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/deposition/common/components/deposition_card_widget.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/repository_imp/error_receipt_repository_impl.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/repository_imp/report_error_receipt_repository_impl.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/presentation/bloc/report_error_on_receipt_bloc.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/presentation/ui/report_error_on_receipt_screen.dart";

import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_report_error_receipt_api.dart";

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

void main() {
  late ErrorReceiptRepositoryImpl errorReceiptRepositoryImpl;
  late ReportErrReceiptRepositoryImpl reportErrReceiptRepositoryImpl;
  late MockErrorReceiptSuccessApi mockErrorReceiptSuccessApi;
  late MockErrorReceiptFailureApi mockErrorReceiptFailureApi;
  late MockReportErrReceiptSuccessApi mockReportErrReceiptSuccessApi;
  late MockReportErrReceiptFailureApi mockReportErrReceiptFailureApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockReportErrReceiptActions mockActions;
  late MockAllocatedAccountSyncDBSource mockDbSource;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockActions = MockReportErrReceiptActions();
    mockErrorReceiptSuccessApi = MockErrorReceiptSuccessApi();
    mockErrorReceiptFailureApi = MockErrorReceiptFailureApi();
    mockReportErrReceiptSuccessApi = MockReportErrReceiptSuccessApi();
    mockReportErrReceiptFailureApi = MockReportErrReceiptFailureApi();
    mockDbSource = MockAllocatedAccountSyncDBSource();
  });

  testWidgets("Report error On receipt Screen - Initial Setup with Go Back Tap",
      (WidgetTester tester) async {
    errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      errorReceiptApi: mockErrorReceiptSuccessApi,
    );
    reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        reportErrReceiptApi: mockReportErrReceiptSuccessApi);
    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl, mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ReportErrorOnReceiptBloc>(
        create: (_) =>
            reportErrorOnReceiptBloc..add(GetReportErrorOnReceiptsEvent()),
        child: ReportErrorOnReceiptScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check initial key value widget available
    expect(
        find.byType(DepositionCardWidget, skipOffstage: false), findsOneWidget);

    final backButton = find.byKey(ReportErrOnReceiptWidgetKeys.backButton);
    await tester.tap(backButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Report error On receipt Screen - Initial Setup with Kabab Menu Click",
      (WidgetTester tester) async {
    errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      errorReceiptApi: mockErrorReceiptSuccessApi,
    );
    reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        reportErrReceiptApi: mockReportErrReceiptSuccessApi);

    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl, mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ReportErrorOnReceiptBloc>(
        create: (_) =>
            reportErrorOnReceiptBloc..add(GetReportErrorOnReceiptsEvent()),
        child: ReportErrorOnReceiptScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check kebab menu button widget is available
    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);

    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();
  });
  testWidgets("Report error On receipt Screen - Failure",
      (WidgetTester tester) async {
    errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      errorReceiptApi: mockErrorReceiptFailureApi,
    );
    reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        reportErrReceiptApi: mockReportErrReceiptFailureApi);
    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl, mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ReportErrorOnReceiptBloc>(
        create: (_) =>
            reportErrorOnReceiptBloc..add(GetReportErrorOnReceiptsEvent()),
        child: ReportErrorOnReceiptScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(Duration(milliseconds: 300));

    // Check initial key value widget available
    expect(find.text("Technical error occurred", skipOffstage: false),
        findsWidgets);
  });

  testWidgets(
      "Report error On receipt Screen - Report Error Receipt Button Click",
      (WidgetTester tester) async {
    errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      errorReceiptApi: mockErrorReceiptSuccessApi,
    );
    reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        reportErrReceiptApi: mockReportErrReceiptSuccessApi);

    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl, mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ReportErrorOnReceiptBloc>(
        create: (_) =>
            reportErrorOnReceiptBloc..add(GetReportErrorOnReceiptsEvent()),
        child: ReportErrorOnReceiptScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();

    final reportErrButton =
        find.byType(FilledButtonWidget, skipOffstage: false);
    expect(reportErrButton, findsOneWidget);
    // Tap on reportErrButton button
    await tester.tap(reportErrButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });
}
