import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/filter_chip/filter_chip_widget.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_filter_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/repository_imp/linked_loan_filter_repository_impl.dart";
import "package:fos_collection/features/accounts/linked_loan/data/repository_imp/linked_loan_repository_impl.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/bloc/linked_loan_bloc.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/ui/linked_loan_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_linked_loan_data_source.dart";
import "../../mock_data/mock_linked_loan_filter_data_source.dart";

class MockLinkedLoanFilterApi extends Mock implements LinkedLoanFilterApi {}

class MockLinkedLinkedLoanApi extends Mock implements LinkedLoanApi {}

void main() {
  late LinkedLoanFilterRepositoryImpl linkedLoanFilterRepositoryImpl;
  late LinkedLoanRepositoryImpl linkedLoanRepositoryImpl;
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("Linked Loan Screen with Chip filter Data",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    final MockLinkedLoanSuccessApi mockLinkedLoanSuccessApi =
        MockLinkedLoanSuccessApi();
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: mockLinkedLoanSuccessApi);
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<LinkedLoanBloc>(
        create: (_) => linkedLoanBloc
          ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(),
              isInitialAPICall: true)),
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    linkedLoanBloc.emit(LinkedLoanState());
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();
  });

  testWidgets("Linked Loan Screen with Chip filter OnTap",
      (WidgetTester tester) async {
    final MockLinkedLoanFilterSuccessApi mockLinkedLoanFilterSuccessApi =
        MockLinkedLoanFilterSuccessApi();
    linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      linkedLoanFilterApi: mockLinkedLoanFilterSuccessApi,
    );
    linkedLoanRepositoryImpl = LinkedLoanRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        linkedLoanApi: MockLinkedLinkedLoanApi());
    final LinkedLoanBloc linkedLoanBloc = LinkedLoanBloc(
        linkedLoanFilterRepository: linkedLoanFilterRepositoryImpl,
        linkedLoanRepository: linkedLoanRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<LinkedLoanBloc>(
        create: (_) => linkedLoanBloc
          ..add(LinkedLoanInitialEvent(getAccountDetailsEntity(),
              isInitialAPICall: true)),
        child: LinkedLoanView(
          accountDetailsEntity: getAccountDetailsEntity(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(LinkedLoanView), findsWidgets);

    linkedLoanBloc.emit(LinkedLoanState());
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));

    expect(find.byType(FilterChipWidget), findsWidgets);
    await tester.pumpAndSettle();

    await tester.tap(find.text("Disposal Loss"));
    await tester.pumpAndSettle();
    //Check Count
    expect(find.text("1"), findsOneWidget);
    //Tap on Broken PTP
    await tester.tap(find.text("Bad Debt"));
    await tester.pumpAndSettle();
    //Check count should be increased
    expect(find.text("2"), findsOneWidget);
    //Tap on Broken PTP Again
    await tester.tap(find.text("Bad Debt"));
    await tester.pumpAndSettle();
    //Check count should be increased
    expect(find.text("1"), findsOneWidget);
  });
}
