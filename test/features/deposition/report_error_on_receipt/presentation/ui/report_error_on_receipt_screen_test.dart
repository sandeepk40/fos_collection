import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/presentation/ui/components/select_receipts_with_checkbox_widget.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/repository_imp/error_receipt_repository_impl.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/repository_imp/rejected_receipts_repository_impl.dart";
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
  late RejectedReceiptsRepositoryImpl rejectedReceiptsRepositoryImpl;
  late MockErrorReceiptSuccessApi mockErrorReceiptSuccessApi;
  late MockErrorReceiptFailureApi mockErrorReceiptFailureApi;
  late MockReportErrReceiptSuccessApi mockReportErrReceiptSuccessApi;
  late MockReportErrReceiptFailureApi mockReportErrReceiptFailureApi;
  late MockRejectedReceiptsSuccessApi mockRejectedReceiptsSuccessApi;
  late MockRejectedReceiptsFailureApi mockRejectedReceiptsFailureApi;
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
    mockRejectedReceiptsSuccessApi = MockRejectedReceiptsSuccessApi();
    mockRejectedReceiptsFailureApi = MockRejectedReceiptsFailureApi();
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

    rejectedReceiptsRepositoryImpl = RejectedReceiptsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        rejectedReceiptsApi: mockRejectedReceiptsSuccessApi);

    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(
            errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl,
            mockDbSource,
            rejectedReceiptsRepositoryImpl);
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
    expect(find.byType(SelectReceiptsWithCheckBoxWidget, skipOffstage: false),
        findsWidgets);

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
    rejectedReceiptsRepositoryImpl = RejectedReceiptsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        rejectedReceiptsApi: mockRejectedReceiptsSuccessApi);
    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(
            errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl,
            mockDbSource,
            rejectedReceiptsRepositoryImpl);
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
    verify(() => mockNavigatorObserver.didPush(any(), any()));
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
    rejectedReceiptsRepositoryImpl = RejectedReceiptsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        rejectedReceiptsApi: mockRejectedReceiptsFailureApi);
    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(
            errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl,
            mockDbSource,
            rejectedReceiptsRepositoryImpl);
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
    rejectedReceiptsRepositoryImpl = RejectedReceiptsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        rejectedReceiptsApi: mockRejectedReceiptsSuccessApi);
    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(
            errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl,
            mockDbSource,
            rejectedReceiptsRepositoryImpl);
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

  testWidgets(
      "Report error On receipt Screen - Report Error Receipt Button Click Failure",
      (WidgetTester tester) async {
    errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      errorReceiptApi: mockErrorReceiptSuccessApi,
    );
    reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        reportErrReceiptApi: mockReportErrReceiptFailureApi);
    rejectedReceiptsRepositoryImpl = RejectedReceiptsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        rejectedReceiptsApi: mockRejectedReceiptsSuccessApi);
    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(
            errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl,
            mockDbSource,
            rejectedReceiptsRepositoryImpl);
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

  testWidgets(
      "Report error On receipt Screen - Initial Setup with Help Desk Tap",
      (WidgetTester tester) async {
    errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      errorReceiptApi: mockErrorReceiptSuccessApi,
    );
    reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        reportErrReceiptApi: mockReportErrReceiptSuccessApi);

    rejectedReceiptsRepositoryImpl = RejectedReceiptsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        rejectedReceiptsApi: mockRejectedReceiptsSuccessApi);

    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(
            errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl,
            mockDbSource,
            rejectedReceiptsRepositoryImpl);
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

    // Click on kebabMenu
    await tester.tap(find.byIcon(FOSIcons.kebab_menu));
    await tester.pumpAndSettle();

    // Click on Helpdesk
    final helpDeskMenu = find.text("Helpdesk").first;
    await tester.tap(helpDeskMenu);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });

  testWidgets("Report error On receipt Screen  - Select receipts manually",
      (WidgetTester tester) async {
    errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      errorReceiptApi: mockErrorReceiptSuccessApi,
    );
    reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        reportErrReceiptApi: mockReportErrReceiptSuccessApi);

    rejectedReceiptsRepositoryImpl = RejectedReceiptsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        rejectedReceiptsApi: mockRejectedReceiptsSuccessApi);

    ReportErrorOnReceiptBloc reportErrorOnReceiptBloc =
        ReportErrorOnReceiptBloc(
            errorReceiptRepositoryImpl,
            reportErrReceiptRepositoryImpl,
            mockDbSource,
            rejectedReceiptsRepositoryImpl);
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
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    expect(find.byKey(ReportErrOnReceiptWidgetKeys.rejectedReceiptsView),
        findsWidgets);

    final checkbox = find.byType(Checkbox, skipOffstage: false);
    expect(checkbox, findsWidgets);

    await tester.tap(checkbox.at(1));
    await tester.pumpAndSettle();

    final reportErrButton = find.byType(FilledButtonWidget);
    await tester.tap(reportErrButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    verify(() => mockNavigatorObserver.didPop(any(), any()));
  });
}
