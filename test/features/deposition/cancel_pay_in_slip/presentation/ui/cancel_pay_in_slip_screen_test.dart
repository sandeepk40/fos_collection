import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/dialog_box/custom_dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/repositories_impl/cancel_pis_repository_impl.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/presentation/bloc/cancel_pis_bloc.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/presentation/ui/cancel_pay_in_slip_screen.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/repository_imp/view_pay_in_slip_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_view_pay_in_slip_data.dart";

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
  late ViewPayInSlipRepositoryImpl viewPayInSlipRepositoryImpl;
  late CancelPISRepositoryImpl cancelPISRepositoryImpl;
  late MockViewPayInSlipSuccessApi mockViewPayInSlipSuccessApi;
  late MockViewPayInSlipFailureApi mockViewPayInSlipFailureApi;
  late MockCancelPISSuccessApi mockCancelPISSuccessApi;
  late MockCancelPISFailureApi mockCancelPISFailureApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockCancelPayInSlipActions mockActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockViewPayInSlipSuccessApi = MockViewPayInSlipSuccessApi();
    mockCancelPISSuccessApi = MockCancelPISSuccessApi();
    mockCancelPISFailureApi = MockCancelPISFailureApi();
    mockViewPayInSlipFailureApi = MockViewPayInSlipFailureApi();
    mockActions = MockCancelPayInSlipActions();
  });

  testWidgets("Cancel PIS Screen - Initial Setup with Go Back Tap",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipSuccessApi,
    );
    cancelPISRepositoryImpl = CancelPISRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      cancelPISApi: mockCancelPISSuccessApi,
    );

    CancelPISBloc cancelPISBloc = CancelPISBloc(
        viewPayInSlipRepo: viewPayInSlipRepositoryImpl,
        cancelPISRepo: cancelPISRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<CancelPISBloc>(
        create: (_) => cancelPISBloc..add(GetPISListEvent()),
        child: CancelPayInSlipScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    final backButton = find.byKey(CancelPayInSlipWidgetKeys.backButton);
    await tester.tap(backButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPop(any(), any()));
  });

  testWidgets("Cancel PIS Screen - Initial Setup with Help Desk Tap",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipSuccessApi,
    );
    cancelPISRepositoryImpl = CancelPISRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      cancelPISApi: mockCancelPISSuccessApi,
    );

    CancelPISBloc cancelPISBloc = CancelPISBloc(
        viewPayInSlipRepo: viewPayInSlipRepositoryImpl,
        cancelPISRepo: cancelPISRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<CancelPISBloc>(
        create: (_) => cancelPISBloc..add(GetPISListEvent()),
        child: CancelPayInSlipScreen(actions: mockActions),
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

  testWidgets("Cancel PIS Screen - With failure response",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipFailureApi,
    );
    cancelPISRepositoryImpl = CancelPISRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      cancelPISApi: mockCancelPISSuccessApi,
    );

    CancelPISBloc cancelPISBloc = CancelPISBloc(
        viewPayInSlipRepo: viewPayInSlipRepositoryImpl,
        cancelPISRepo: cancelPISRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<CancelPISBloc>(
        create: (_) => cancelPISBloc..add(GetPISListEvent()),
        child: CancelPayInSlipScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.text("Technical error occurred"), findsWidgets);
  });

  testWidgets("Cancel PIS Screen - Cancel Pis button Tap success",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipSuccessApi,
    );
    cancelPISRepositoryImpl = CancelPISRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      cancelPISApi: mockCancelPISSuccessApi,
    );

    CancelPISBloc cancelPISBloc = CancelPISBloc(
        viewPayInSlipRepo: viewPayInSlipRepositoryImpl,
        cancelPISRepo: cancelPISRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<CancelPISBloc>(
        create: (_) => cancelPISBloc..add(GetPISListEvent()),
        child: CancelPayInSlipScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    final selectAllButton =
        find.byKey(CancelPayInSlipWidgetKeys.selectAllCheckbox);
    await tester.tap(selectAllButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    final cancelButton = find.byType(FilledButtonWidget);
    await tester.tap(cancelButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    find.byType(CustomDialogBoxWidget);

    final confirmButton = find.text("Yes, Cancel");
    await tester.tap(confirmButton, warnIfMissed: false);

    verify(() => mockNavigatorObserver.didPop(any(), any()));
    find.text("Pay-in slip generated successfully");
  });

  testWidgets("Cancel PIS Screen - Cancel Pis button Tap failure",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipSuccessApi,
    );
    cancelPISRepositoryImpl = CancelPISRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      cancelPISApi: mockCancelPISFailureApi,
    );

    CancelPISBloc cancelPISBloc = CancelPISBloc(
        viewPayInSlipRepo: viewPayInSlipRepositoryImpl,
        cancelPISRepo: cancelPISRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<CancelPISBloc>(
        create: (_) => cancelPISBloc..add(GetPISListEvent()),
        child: CancelPayInSlipScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    final selectAllButton =
        find.byKey(CancelPayInSlipWidgetKeys.selectAllCheckbox);
    await tester.tap(selectAllButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    final cancelButton = find.byType(FilledButtonWidget);
    await tester.tap(cancelButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    find.byType(CustomDialogBoxWidget);

    final confirmButton = find.text("Yes, Cancel");
    await tester.tap(confirmButton, warnIfMissed: false);

    verify(() => mockNavigatorObserver.didPop(any(), any()));
  });
}
