import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/user_bank_list_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/add_bank_branch_ack_pis_widget.dart";
import "package:fos_collection/features/deposition/rectify_pis/update_bank_unclear_ack/presentation/bloc/update_bank_unclear_ack_bloc.dart";
import "package:fos_collection/features/deposition/rectify_pis/update_bank_unclear_ack/presentation/ui/components/update_bank_unclear_ack_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../common/testable_widget_wrapper.dart";
import "../../../../bank_branch_deposition/mock_data/mock_bank_branch_deposition_remote_data_source.dart";
import "../../../mock_Data/mock_data_update_bank_unclear_ack.dart";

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
  late BankBranchDepositionRepositoryImpl bankBranchDepositionRepositoryImpl;
  late UserBankListRepositoryImpl userBankListRepositoryImpl;
  late UnDepositedPaymentsRepositoryImpl unDepositedPaymentsRepositoryImpl;
  late MockBankBranchDepositionSuccessApi mockBankBranchDepositionSuccessApi;
  late MockBankBranchDepositionFailureApi mockBankBranchDepositionFailureApi;
  late MockUserBankListSuccessApi mockUserBankListSuccessApi;

  late MockUnDepositedPaymentsApi mockUnDepositedPaymentsApi;
  late MockUnDepositedPaymentsDbDataSource mockUnDepositedPaymentsDbDataSource;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    mockBankBranchDepositionSuccessApi = MockBankBranchDepositionSuccessApi();
    mockUserBankListSuccessApi = MockUserBankListSuccessApi();
    mockBankBranchDepositionFailureApi = MockBankBranchDepositionFailureApi();
    mockUnDepositedPaymentsDbDataSource = MockUnDepositedPaymentsDbDataSource();
    mockUnDepositedPaymentsApi = MockUnDepositedPaymentsApi();
    unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: mockUnDepositedPaymentsApi,
        dataSource: mockUnDepositedPaymentsDbDataSource);
  });

  testWidgets(
      "Update Bank Unclear ACK Screen - With Rectification Flow with Success",
      (WidgetTester tester) async {
    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionSuccessApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListSuccessApi,
    );
    UpdateBankUnclearAckBloc updateBankUnclearAckBloc =
        UpdateBankUnclearAckBloc(
      bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
      unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
      userBankListRepository: userBankListRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<UpdateBankUnclearAckBloc>(
          create: (_) => updateBankUnclearAckBloc
            ..add(
                GetInitialDetailsEvent(bankBranchDepositionEntity: bbdEntity)),
          child: Material(
            child: UpdateBankUnclearAckView(
                bankBranchDepositionEntity: bbdEntity,
                onSuccessSubmitPIS: (title) {},
                onFailureSubmitPIS: (failureText) {}),
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check Bank dropdown
    final dropDownWidget = find.byKey(Key("FC_BankAccount"));
    expect(dropDownWidget, findsOneWidget);

    // TODO: Image Capture Add Button Click
    final ackSlipCard = find.byType(AddAckPisWidget);
    final kebabMenu = find.descendant(
      of: ackSlipCard,
      matching: find.byIcon(FOSIcons.kebab_menu),
    );
    expect(kebabMenu, findsWidgets);

    await tester.tap(kebabMenu.first);
    await tester.pumpAndSettle();

    // Delete Server Image
    await tester.tap(find.text("Delete"), warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(updateBankUnclearAckBloc.state.isSubmitEnable, false);

    // Select the same image
    updateBankUnclearAckBloc.add(SelectAcknowledgmentSlipEvent(0,
        selectedAcknowledgmentSlipImage: xFile));
    await tester.pumpAndSettle();

    // Delete Selected Image
    await tester.tap(kebabMenu.first);
    await tester.pumpAndSettle();

    await tester.tap(find.text("Delete"), warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(updateBankUnclearAckBloc.state.isSubmitEnable, false);

    // Select the same image
    updateBankUnclearAckBloc.add(SelectAcknowledgmentSlipEvent(0,
        selectedAcknowledgmentSlipImage: xFile));
    await tester.pumpAndSettle();

    expect(updateBankUnclearAckBloc.state.isSubmitEnable, true);

    final submitButton = find.text("Submit");
    expect(submitButton, findsOneWidget);

    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Update Bank Unclear ACK Screen - With Rectification Flow with Failure",
      (WidgetTester tester) async {
    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionFailureApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListSuccessApi,
    );
    UpdateBankUnclearAckBloc updateBankUnclearAckBloc =
        UpdateBankUnclearAckBloc(
      bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
      unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
      userBankListRepository: userBankListRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<UpdateBankUnclearAckBloc>(
          create: (_) => updateBankUnclearAckBloc
            ..add(
                GetInitialDetailsEvent(bankBranchDepositionEntity: bbdEntity)),
          child: Material(
            child: UpdateBankUnclearAckView(
                bankBranchDepositionEntity: bbdEntity,
                onSuccessSubmitPIS: (title) {},
                onFailureSubmitPIS: (failureText) {}),
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(updateBankUnclearAckBloc.state.isSubmitEnable, true);

    final submitButton = find.text("Submit");
    expect(submitButton, findsOneWidget);

    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Update Bank Unclear ACK Screen - With Rectification Flow with Close button tap",
      (WidgetTester tester) async {
    bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      bankBranchDepositionApi: mockBankBranchDepositionFailureApi,
    );
    userBankListRepositoryImpl = UserBankListRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      userBankListApi: mockUserBankListSuccessApi,
    );
    UpdateBankUnclearAckBloc updateBankUnclearAckBloc =
        UpdateBankUnclearAckBloc(
      bankBranchDepositionRepository: bankBranchDepositionRepositoryImpl,
      unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
      userBankListRepository: userBankListRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<UpdateBankUnclearAckBloc>(
          create: (_) => updateBankUnclearAckBloc
            ..add(
                GetInitialDetailsEvent(bankBranchDepositionEntity: bbdEntity)),
          child: Material(
            child: UpdateBankUnclearAckView(
                bankBranchDepositionEntity: bbdEntity,
                onSuccessSubmitPIS: (title) {},
                onFailureSubmitPIS: (failureText) {}),
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    final closeButton = find.byIcon(FOSIcons.close);
    expect(closeButton, findsOneWidget);

    await tester.tap(closeButton);
    await tester.pumpAndSettle();
  });
}
