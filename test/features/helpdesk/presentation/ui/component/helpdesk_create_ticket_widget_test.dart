import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "package:fos_collection/features/helpdesk/data/repository_impl/helpdesk_repository_impl.dart";
import "package:fos_collection/features/helpdesk/domain/repositories/helpdesk_repository.dart";
import "package:fos_collection/features/helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "package:mocktail/mocktail.dart";
import "../../../../common/testable_widget_wrapper.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBuildContext mockBuildContext;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockNavigatorObserver = MockNavigatorObserver();
    mockBuildContext = MockBuildContext();
    WidgetsFlutterBinding.ensureInitialized();
  });

  /*testWidgets("Helpdesk Widget Test", (WidgetTester tester) async {

    final MockHelpdeskCreateTicketSuccessApi mockHelpdeskCreateTicketSuccessApi = MockHelpdeskCreateTicketSuccessApi();

    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
    HelpdeskRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        helpdeskCreateTicketApi: mockHelpdeskCreateTicketSuccessApi );

    final HelpDeskBloc helpdeskCreateTicketBloc = HelpDeskBloc(
        helpdeskRepository:helpdeskRepositoryImpl
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskBloc>(
        create: (_) => helpdeskCreateTicketBloc,
        child:  RaiseATicketScreenView()
      ),
    );

    await tester.pumpWidget(widget);
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
    //Look for Raise A Ticket Widget
    expect(find.byType(RaiseATicketScreen), findsWidgets);

    final dropdownIssueFinder = find.byKey(Key('Issue Type'));
    expect(dropdownIssueFinder, findsOneWidget);
    // Tap the first dropdown to open the menu
    await tester.tap(dropdownIssueFinder);
    await tester.pumpAndSettle();

    // Finder for an item in the dropdown menu (replace with actual value)
    final dropdownIssueItemFinder = find.text('Collections issues');
    expect(dropdownIssueItemFinder, findsOneWidget);
    // Tap the desired item in the dropdown menu
    await tester.tap(dropdownIssueItemFinder);
    await tester.pumpAndSettle();
    // Repeat the same process for the second dropdown, editable text field, and submit button
    // Finder for the second dropdown button
    final dropdownSubIssueFinder = find.byKey(Key('Sub Issue Type'));
    expect(dropdownSubIssueFinder, findsOneWidget);
    // Tap the second dropdown to open the menu
    await tester.tap(dropdownSubIssueFinder);
    await tester.pumpAndSettle();
    // Finder for an item in the second dropdown menu (replace with actual value)
    final dropdownSubIssueItemFinder = find.text('QR code not generated');
    expect(dropdownSubIssueItemFinder, findsOneWidget);
    // Tap the desired item in the second dropdown menu
    await tester.tap(dropdownSubIssueItemFinder);
    await tester.pumpAndSettle();
    // Finder for the editable text field
    final textFieldFinder = find.byKey(Key('Add Comments'));
    expect(textFieldFinder, findsOneWidget);
    // Enter text into the editable text field
    await tester.enterText(textFieldFinder, 'Test Comments');
    await tester.pumpAndSettle();
    // Finder for the submit button
    final submitButtonFinder = find.byKey(Key('Submit'));
    expect(submitButtonFinder, findsOneWidget);
    // Tap the submit button
    await tester.tap(submitButtonFinder);
    await tester.pumpAndSettle();
    // Add any additional assertions based on the expected behavior after submitting
  });*/
}