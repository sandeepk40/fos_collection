import "package:flutter/material.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "package:fos_collection/features/helpdesk/data/repository_impl/helpdesk_repository_impl.dart";
import "package:fos_collection/features/helpdesk/domain/repositories/helpdesk_repository.dart";
import "package:fos_collection/features/helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "package:mocktail/mocktail.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockDio extends Mock implements Dio {}

class MockNetworkConnectivityInfo extends Mock implements NetworkConnectivityInfo {}

void main() {

  late MockNavigatorObserver mockNavigatorObserver;
  late MockBuildContext mockBuildContext;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockNavigatorObserver = MockNavigatorObserver();
    mockBuildContext = MockBuildContext();
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets('Helpdesk Actions Test', (WidgetTester tester) async {

    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
    HelpdeskRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        helpdeskCreateTicketApi: HelpdeskCreateTicketApi(MockDio()));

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

    // Finder for the first dropdown button
    final dropdown1Finder = find.byType(DropdownWidget).at(0);
    expect(dropdown1Finder, findsOneWidget);
    // Open the first dropdown and select an item
    await tester.tap(dropdown1Finder);
    await tester.pumpAndSettle();
    await tester.tap(dropdown1Finder.first);
    await tester.pumpAndSettle();
    // Finder for the second dropdown button
    final dropdown2Finder = find.byType(DropdownWidget).at(1);
    expect(dropdown2Finder, findsOneWidget);
    // Open the second dropdown and select an item
    await tester.tap(dropdown2Finder);
    await tester.pumpAndSettle();
    await tester.tap(dropdown2Finder.first);
    await tester.pumpAndSettle();
    // Finder for the editable text field
    final textFieldFinder = find.byKey(Key('k_add_comments'));
    expect(textFieldFinder, findsOneWidget);
    // Enter text into the editable text field
    await tester.enterText(textFieldFinder, 'Test Text');
    await tester.pumpAndSettle();
    // Finder for the submit button
    final submitButtonFinder = find.byKey(Key('k_submit'));
    expect(submitButtonFinder, findsOneWidget);
    await tester.dragUntilVisible(
      submitButtonFinder, // what you want to find
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50), // delta to move
    );
    // Tap the submit button
    await tester.tap(submitButtonFinder);
    await tester.pumpAndSettle();
    // Add assertions here based on the expected behavior after submitting,
    // for example, you can check if a success message is displayed or navigate to a new screen.
    // Example: Assert that a success message is displayed
   /* final successMessageFinder = find.text('Form Submitted Successfully');
    expect(successMessageFinder, findsOneWidget);*/
  });
}