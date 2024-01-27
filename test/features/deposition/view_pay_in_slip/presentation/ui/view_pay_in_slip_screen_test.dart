import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/repository_imp/view_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/ui/view_pay_in_slip_screen.dart";
import "package:mocktail/mocktail.dart" as mocktail;
import "package:bloc_test/bloc_test.dart" as bloc_test;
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
}

void main() {
  late ViewPayInSlipRepositoryImpl viewPayInSlipRepositoryImpl;
  late MockViewPayInSlipSuccessApi mockViewPayInSlipSuccessApi;
  // late MockBankBranchDepositionFailureApi mockBankBranchDepositionFailureApi;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBankBranchDepositionActions mockActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    // mockActions = MockBankBranchDepositionActions();
    mockViewPayInSlipSuccessApi = MockViewPayInSlipSuccessApi();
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
    // verify(() => mockNavigatorObserver.didPop(any(), any()));
  });
}
