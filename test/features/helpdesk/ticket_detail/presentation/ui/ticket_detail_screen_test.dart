import "package:dio/dio.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/history_details/presentation/ui/components/attachment_widget.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/data/repository_impl/ticket_detail_repository_impl.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/domain/repositories/ticket_detail_repository.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/presentation/bloc/ticket_detail_bloc.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/presentation/ticket_detail_widget_keys.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/presentation/ui/ticket_detail_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../data/datasource/ticket_detail_data_source.dart";
import "../../data/repository_impl/ticket_detail_repository_impl_test.dart";
import "../../mock_data/mock_ticket_detail_action.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockTicketDetailRepository extends Mock
    implements TicketDetailRepository {}

// class MockTicketDetailApi extends Mock implements TicketDetailApi {
//   MockTicketDetailApi(MockDio mockDio) {}
// }

class MockDio extends Mock implements Dio {}

void main() {
  late MockTicketDetailActions mockActions;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockTicketDetailApi mockTicketDetailApi;
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();

    mockActions = MockTicketDetailActions();
    mockNavigatorObserver = MockNavigatorObserver();
    mockTicketDetailApi = MockTicketDetailApi();
    registerFallbackValue(FakeRoute());
  });

  group("Ticket detail", () {
    testWidgets("Ticket Detail Test inital state", (WidgetTester tester) async {
      final TicketDetailRepository ticketDetailRepository =
          TicketDetailRepositoryImpl(
              networkInfo: MockNetworkConnectivityInfo(),
              ticketDetailApi: mockTicketDetailApi);
      final TicketDetailBloc ticketDetailBloc = TicketDetailBloc(
        ticketDetailRepository: ticketDetailRepository,
      );

      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<TicketDetailBloc>(
            create: (_) => ticketDetailBloc,
            child: TicketDetailView(
              ticketId: "123",
              ticketDetailActions: mockActions,
            )),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));

      expect(find.byKey(TicketDetailWidgetKeys.scaffold), findsOneWidget);
      await tester.pumpWidget(widget);
      expect(find.byType(AttachmentWidget), findsOne);
      AttachmentWidget attachmentWidget = find
          .byType(AttachmentWidget)
          .first
          .evaluate()
          .single
          .widget as AttachmentWidget;
      attachmentWidget.onTapAttachment!("", "");
      await tester.pumpAndSettle();
    });

    testWidgets("Ticket Detail Test kebab menu", (WidgetTester tester) async {
      final TicketDetailRepository ticketDetailRepository =
          TicketDetailRepositoryImpl(
              networkInfo: MockNetworkConnectivityInfo(),
              ticketDetailApi: mockTicketDetailApi);
      final TicketDetailBloc ticketDetailBloc = TicketDetailBloc(
        ticketDetailRepository: ticketDetailRepository,
      );

      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<TicketDetailBloc>(
            create: (_) => ticketDetailBloc,
            child: TicketDetailView(
              ticketId: "123",
              ticketDetailActions: mockActions,
            )),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));

      expect(find.byKey(TicketDetailWidgetKeys.scaffold), findsOneWidget);
      await tester.pumpWidget(widget);
      final kebabMenu = find.byType(kebabMenuButton);
      expect(kebabMenu, findsOneWidget);

      // Click on kebabMenu
      await tester.tap(kebabMenu);
      await tester.pumpAndSettle();

      // Click on Report error on receipt
      await tester.tap(find.text("Raise a Ticket"));
      // Click on back
      final temp = find.byType(IconButton).first;
      await tester.dragUntilVisible(
        temp,
        find.byType(SingleChildScrollView), // widget you want to scroll
        const Offset(0, 50),
      );
      await tester.pumpAndSettle();
      await tester.tap(temp, warnIfMissed: false);
    });

    testWidgets("Ticket Detail Test has not additional Data (isExpanded)",
        (WidgetTester tester) async {
      final TicketDetailRepository ticketDetailRepository =
          TicketDetailRepositoryImpl(
              networkInfo: MockNetworkConnectivityInfo(),
              ticketDetailApi: mockTicketDetailApi);

      final TicketDetailBloc ticketDetailBloc = TicketDetailBloc(
        ticketDetailRepository: ticketDetailRepository,
      );

      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<TicketDetailBloc>(
            create: (_) => ticketDetailBloc,
            child: TicketDetailView(
              ticketId: "123",
              ticketDetailActions: mockActions,
            )),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
      expect(find.byType(TicketDetailView), findsWidgets);

      expect(find.byKey(TicketDetailWidgetKeys.scaffold), findsOneWidget);
      await tester.pumpWidget(widget);

      final addButtonFinder =
          find.byKey(TicketDetailWidgetKeys.addCommentAndAttachment);

      expect(addButtonFinder, findsOneWidget);
      await tester.pumpWidget(widget);
    });

    testWidgets("Ticket Detail Test has additional Data",
        (WidgetTester tester) async {
      final TicketDetailRepository ticketDetailRepository =
          TicketDetailRepositoryImpl(
              networkInfo: MockNetworkConnectivityInfo(),
              ticketDetailApi: mockTicketDetailApi);
      final TicketDetailBloc ticketDetailBloc = TicketDetailBloc(
        ticketDetailRepository: ticketDetailRepository,
      );

      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<TicketDetailBloc>(
            create: (_) => ticketDetailBloc,
            child: TicketDetailView(
              ticketId: "123",
              ticketDetailActions: mockActions,
            )),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
      expect(find.byType(TicketDetailView), findsWidgets);

      expect(find.byKey(TicketDetailWidgetKeys.scaffold), findsOneWidget);
      await tester.pumpWidget(widget);

      final addButtonFinder =
          find.byKey(TicketDetailWidgetKeys.addCommentAndAttachment);

      ticketDetailBloc.add(ViewCommetDocumentUploadEvent(isExpanded: true));
      expect(addButtonFinder, findsOneWidget);
      await tester.pumpWidget(widget);

      final textFieldFinder = find.byKey(TicketDetailWidgetKeys.kaddComments);
      expect(textFieldFinder, findsOneWidget);
      await tester.pumpWidget(widget);
    });

    testWidgets("Ticket Detail Test comment text enter",
        (WidgetTester tester) async {
      final TicketDetailRepository ticketDetailRepository =
          TicketDetailRepositoryImpl(
              networkInfo: MockNetworkConnectivityInfo(),
              ticketDetailApi: mockTicketDetailApi);
      final TicketDetailBloc ticketDetailBloc = TicketDetailBloc(
        ticketDetailRepository: ticketDetailRepository,
      );

      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<TicketDetailBloc>(
            create: (_) => ticketDetailBloc,
            child: TicketDetailView(
              ticketId: "123",
              ticketDetailActions: mockActions,
            )),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
      expect(find.byType(TicketDetailView), findsWidgets);

      expect(find.byKey(TicketDetailWidgetKeys.scaffold), findsOneWidget);
      await tester.pumpWidget(widget);

      final addButtonFinder =
          find.byKey(TicketDetailWidgetKeys.addCommentAndAttachment);

      ticketDetailBloc.add(ViewCommetDocumentUploadEvent(isExpanded: true));
      expect(addButtonFinder, findsOneWidget);
      await tester.pumpWidget(widget);

      final textFieldFinder = find.byKey(TicketDetailWidgetKeys.kaddComments);
      expect(textFieldFinder, findsOneWidget);
      await tester.pumpWidget(widget);
      await tester.enterText(textFieldFinder, "Test Comments");

      ticketDetailBloc.add(OnCommentUpdated(comments: "testing123"));
    });

    testWidgets("Ticket Detail Submit Button Test",
        (WidgetTester tester) async {
      final TicketDetailRepository ticketDetailRepository =
          TicketDetailRepositoryImpl(
              networkInfo: MockNetworkConnectivityInfo(),
              ticketDetailApi: mockTicketDetailApi);
      final TicketDetailBloc ticketDetailBloc = TicketDetailBloc(
        ticketDetailRepository: ticketDetailRepository,
      );

      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<TicketDetailBloc>(
            create: (_) => ticketDetailBloc,
            child: TicketDetailView(
              ticketId: "123",
              ticketDetailActions: mockActions,
            )),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
      expect(find.byType(TicketDetailView), findsWidgets);

      expect(find.byKey(TicketDetailWidgetKeys.scaffold), findsOneWidget);
      await tester.pumpWidget(widget);

      final addButtonFinder =
          find.byKey(TicketDetailWidgetKeys.addCommentAndAttachment);

      ticketDetailBloc.add(ViewCommetDocumentUploadEvent(isExpanded: true));
      expect(addButtonFinder, findsOneWidget);
      await tester.pumpWidget(widget);

      final textFieldFinder = find.byKey(TicketDetailWidgetKeys.kaddComments);
      expect(textFieldFinder, findsOneWidget);
      await tester.pumpWidget(widget);

      final submitButtonFinder =
          find.byKey(TicketDetailWidgetKeys.submitButton);
      expect(submitButtonFinder, findsOneWidget);
      await tester.dragUntilVisible(
        submitButtonFinder, find.byType(SingleChildScrollView),
        // widget you want to scroll
        const Offset(0, 50),
      );
      // Tap the submit button
      await tester.tap(submitButtonFinder);
      await tester.pumpAndSettle();

      ticketDetailBloc.add(UpdateTicketEvent());
    });
  });
}
