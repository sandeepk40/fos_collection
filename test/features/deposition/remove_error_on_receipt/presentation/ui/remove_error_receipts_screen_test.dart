import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";

import "package:fos_collection/features/deposition/remove_receipt_error/data/repositories_impl/get_error_receipts_repository_impl.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/data/repositories_impl/update_receipt_status_repository_impl.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/presentation/bloc/remove_error_receipts_bloc.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/presentation/ui/remove_error_receipts_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_view_remove_error_receipts_data.dart";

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
  late GetErrorReceiptsRepositoryImpl getErrorReceiptsRepositoryImpl;
  late UpdateReceiptsStatusRepositoryImpl updateReceiptsStatusRepositoryImpl;
  late MockGetErrorReceiptsSuccessApi mockGetErrorReceiptsSuccessApi;
  late MockGetErrorReceiptsFailureApi mockGetErrorReceiptsFailureApi;
  late MockUpdateReceiptStatusSuccessApi mockUpdateReceiptStatusSuccessApi;
  late MockUpdateReceiptStatusFailureApi mockUpdateReceiptStatusFailureApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockRemoveErrorReceiptsActions mockActions;
  late MockAllocatedAccountSyncDBSource mockDbSource;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockGetErrorReceiptsSuccessApi = MockGetErrorReceiptsSuccessApi();
    mockUpdateReceiptStatusSuccessApi = MockUpdateReceiptStatusSuccessApi();
    mockUpdateReceiptStatusFailureApi = MockUpdateReceiptStatusFailureApi();
    mockGetErrorReceiptsFailureApi = MockGetErrorReceiptsFailureApi();
    mockActions = MockRemoveErrorReceiptsActions();
    mockDbSource = MockAllocatedAccountSyncDBSource();
  });

  testWidgets("Remove Error Receipts Screen - Initial Setup with Go Back Tap",
      (WidgetTester tester) async {
    getErrorReceiptsRepositoryImpl = GetErrorReceiptsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getErrorReceiptsApi: mockGetErrorReceiptsSuccessApi,
    );
    updateReceiptsStatusRepositoryImpl = UpdateReceiptsStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        updateReceiptStatusApi: mockUpdateReceiptStatusSuccessApi);

    RemoveErrorReceiptsBloc removeErrorReceiptsBloc = RemoveErrorReceiptsBloc(
        getErrorReceiptsRepo: getErrorReceiptsRepositoryImpl,
        updateReceiptStatusRepo: updateReceiptsStatusRepositoryImpl,
        accountSyncDb: mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RemoveErrorReceiptsBloc>(
        create: (_) => removeErrorReceiptsBloc..add(GetErrorReceiptsEvent()),
        child: RemoveErrorReceiptsScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    final backButton = find.byKey(RemoveErrReceiptsWidgetKeys.backButton);
    await tester.tap(backButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPop(any(), any()));
  });

  testWidgets("Remove Error Receipts Screen - Initial Setup with Help Desk Tap",
      (WidgetTester tester) async {
    getErrorReceiptsRepositoryImpl = GetErrorReceiptsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getErrorReceiptsApi: mockGetErrorReceiptsSuccessApi,
    );
    updateReceiptsStatusRepositoryImpl = UpdateReceiptsStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        updateReceiptStatusApi: mockUpdateReceiptStatusSuccessApi);

    RemoveErrorReceiptsBloc removeErrorReceiptsBloc = RemoveErrorReceiptsBloc(
        getErrorReceiptsRepo: getErrorReceiptsRepositoryImpl,
        updateReceiptStatusRepo: updateReceiptsStatusRepositoryImpl,
        accountSyncDb: mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RemoveErrorReceiptsBloc>(
        create: (_) => removeErrorReceiptsBloc..add(GetErrorReceiptsEvent()),
        child: RemoveErrorReceiptsScreen(actions: mockActions),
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

  testWidgets("Remove Error Receipts Screen - With failure response",
      (WidgetTester tester) async {
    getErrorReceiptsRepositoryImpl = GetErrorReceiptsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getErrorReceiptsApi: mockGetErrorReceiptsFailureApi,
    );
    updateReceiptsStatusRepositoryImpl = UpdateReceiptsStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        updateReceiptStatusApi: mockUpdateReceiptStatusSuccessApi);

    RemoveErrorReceiptsBloc removeErrorReceiptsBloc = RemoveErrorReceiptsBloc(
        getErrorReceiptsRepo: getErrorReceiptsRepositoryImpl,
        updateReceiptStatusRepo: updateReceiptsStatusRepositoryImpl,
        accountSyncDb: mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RemoveErrorReceiptsBloc>(
        create: (_) => removeErrorReceiptsBloc..add(GetErrorReceiptsEvent()),
        child: RemoveErrorReceiptsScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.text("Technical error occurred"), findsWidgets);
  });

  testWidgets(
      "Remove Error Receipts Screen - Remove reported error receipts button Tap success",
      (WidgetTester tester) async {
    getErrorReceiptsRepositoryImpl = GetErrorReceiptsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getErrorReceiptsApi: mockGetErrorReceiptsSuccessApi,
    );
    updateReceiptsStatusRepositoryImpl = UpdateReceiptsStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        updateReceiptStatusApi: mockUpdateReceiptStatusSuccessApi);

    RemoveErrorReceiptsBloc removeErrorReceiptsBloc = RemoveErrorReceiptsBloc(
        getErrorReceiptsRepo: getErrorReceiptsRepositoryImpl,
        updateReceiptStatusRepo: updateReceiptsStatusRepositoryImpl,
        accountSyncDb: mockDbSource);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RemoveErrorReceiptsBloc>(
        create: (_) => removeErrorReceiptsBloc..add(GetErrorReceiptsEvent()),
        child: RemoveErrorReceiptsScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    final selectAllButton =
        find.byKey(RemoveErrReceiptsWidgetKeys.selectAllCheckbox);
    await tester.tap(selectAllButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    final removeErrButton = find.byType(FilledButtonWidget);
    await tester.tap(removeErrButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    verify(() => mockNavigatorObserver.didPop(any(), any()));
    // find.text("Receipts Status updated successfully");
  });

  testWidgets(
      "Remove Error Receipts Screen - Remove reported error receipts button Tap failure",
      (WidgetTester tester) async {
    getErrorReceiptsRepositoryImpl = GetErrorReceiptsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getErrorReceiptsApi: mockGetErrorReceiptsSuccessApi,
    );
    updateReceiptsStatusRepositoryImpl = UpdateReceiptsStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        updateReceiptStatusApi: mockUpdateReceiptStatusFailureApi);

    RemoveErrorReceiptsBloc removeErrorReceiptsBloc = RemoveErrorReceiptsBloc(
        getErrorReceiptsRepo: getErrorReceiptsRepositoryImpl,
        updateReceiptStatusRepo: updateReceiptsStatusRepositoryImpl,
        accountSyncDb: mockDbSource);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RemoveErrorReceiptsBloc>(
        create: (_) => removeErrorReceiptsBloc..add(GetErrorReceiptsEvent()),
        child: RemoveErrorReceiptsScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    final selectAllButton =
        find.byKey(RemoveErrReceiptsWidgetKeys.selectAllCheckbox);
    await tester.tap(selectAllButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    final removeErrButton = find.byType(FilledButtonWidget);
    await tester.tap(removeErrButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    verifyNever(() => mockNavigatorObserver.didPop(any(), any()));
  });

  testWidgets("Remove Error Receipts Screen - Select receipts manually",
      (WidgetTester tester) async {
    getErrorReceiptsRepositoryImpl = GetErrorReceiptsRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      getErrorReceiptsApi: mockGetErrorReceiptsSuccessApi,
    );
    updateReceiptsStatusRepositoryImpl = UpdateReceiptsStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        updateReceiptStatusApi: mockUpdateReceiptStatusSuccessApi);

    RemoveErrorReceiptsBloc removeErrorReceiptsBloc = RemoveErrorReceiptsBloc(
        getErrorReceiptsRepo: getErrorReceiptsRepositoryImpl,
        updateReceiptStatusRepo: updateReceiptsStatusRepositoryImpl,
        accountSyncDb: mockDbSource);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RemoveErrorReceiptsBloc>(
        create: (_) => removeErrorReceiptsBloc..add(GetErrorReceiptsEvent()),
        child: RemoveErrorReceiptsScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsWidgets);

    expect(find.byKey(RemoveErrReceiptsWidgetKeys.cashListview), findsWidgets);

    final checkbox = find.byType(Checkbox, skipOffstage: false);
    expect(checkbox, findsWidgets);

    await tester.tap(checkbox.at(1));
    await tester.pumpAndSettle();

    final removeErrButton = find.byType(FilledButtonWidget);
    await tester.tap(removeErrButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    verify(() => mockNavigatorObserver.didPop(any(), any()));
  });
}
