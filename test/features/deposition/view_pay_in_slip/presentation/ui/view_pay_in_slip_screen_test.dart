import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/deposition_widget_keys.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/repository_imp/view_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/ui/components/view_pay_in_slip_card_widget.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/ui/view_pay_in_slip_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_view_pay_in_slip_api.dart";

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
  late MockViewPayInSlipSuccessApi mockViewPayInSlipSuccessApi;
  late MockViewPayInSlipFailureApi mockViewPayInSlipFailureApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBankBranchDepositionActions mockActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockViewPayInSlipSuccessApi = MockViewPayInSlipSuccessApi();
    mockViewPayInSlipFailureApi = MockViewPayInSlipFailureApi();
    mockActions = MockBankBranchDepositionActions();
  });

  testWidgets("ViewPayInSlip Screen - Initial Setup with Go Back Tap",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipSuccessApi,
    );

    ViewPayInSlipBloc viewPayInSlipBloc =
        ViewPayInSlipBloc(viewPayInSlipRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ViewPayInSlipBloc>(
        create: (_) => viewPayInSlipBloc..add(GetViewPaySlipEvent()),
        child: ViewPayInSlipScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check initial ApplicationChipWidget available
    expect(
        find.byType(ApplicationChipWidget<ViewPayInSlipType>,
            skipOffstage: false),
        findsOneWidget);
    expect(find.byType(ChoiceChip, skipOffstage: false), findsWidgets);

    final backButton = find.byKey(BankBranchDepositionWidgetKeys.backButton);
    await tester.tap(backButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPop(any(), any()));
  });

  testWidgets("ViewPayInSlip Screen - Initial Setup with Help Desk Tap",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipSuccessApi,
    );

    ViewPayInSlipBloc viewPayInSlipBloc =
        ViewPayInSlipBloc(viewPayInSlipRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ViewPayInSlipBloc>(
        create: (_) => viewPayInSlipBloc..add(GetViewPaySlipEvent()),
        child: ViewPayInSlipScreen(actions: mockActions),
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

  testWidgets("ViewPayInSlip Screen - Chip Filter Tap",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipSuccessApi,
    );

    ViewPayInSlipBloc viewPayInSlipBloc =
        ViewPayInSlipBloc(viewPayInSlipRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ViewPayInSlipBloc>(
        create: (_) => viewPayInSlipBloc..add(GetViewPaySlipEvent()),
        child: ViewPayInSlipScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check for choice chip widget inside ApplicationChipWidget
    final chipFilterOptions = find.byType(ChoiceChip, skipOffstage: false);
    expect(chipFilterOptions, findsWidgets);

    // Tap on Created chip filter option
    await tester.tap(chipFilterOptions.at(1));
    await tester.pumpAndSettle();

    // Tap on Completed chip filter option
    await tester.tap(chipFilterOptions.last);
    await tester.pumpAndSettle();

    // Tap on All chip filter option
    await tester.tap(chipFilterOptions.first);
    await tester.pumpAndSettle();

    // Tap on error icon in the view pay in slip card
    await tester.tap(find.byType(RawMaterialButton).first);
    await tester.pumpAndSettle();

    // Tap on view pay in slip card
    final viewPayInSlipWidgets =
        find.byType(ViewPayInSlipCardWidget, skipOffstage: false);
    expect(viewPayInSlipWidgets, findsWidgets);
    await tester.tap(viewPayInSlipWidgets.first);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(pisDetailScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });

  testWidgets("ViewPayInSlip Screen - With failure response",
      (WidgetTester tester) async {
    viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      viewPayInSlipApi: mockViewPayInSlipFailureApi,
    );

    ViewPayInSlipBloc viewPayInSlipBloc =
        ViewPayInSlipBloc(viewPayInSlipRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ViewPayInSlipBloc>(
        create: (_) => viewPayInSlipBloc..add(GetViewPaySlipEvent()),
        child: ViewPayInSlipScreen(actions: mockActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
  });
}
