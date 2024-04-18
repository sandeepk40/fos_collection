import "package:flutter/material.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/datasource/helpdesk_create_ticket_api.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/repository_impl/raise_ticket_helpdesk_repository_impl.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/presentation/ui/component/media_widget.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
import "../../../../../common/testable_widget_wrapper.dart";
import "package:network/utils/connectivity_info.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockDio extends Mock implements Dio {}

class MockNetworkConnectivityInfo extends Mock implements NetworkConnectivityInfo {}

void main() {

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("Media Widget Actions Test", (WidgetTester tester) async {

    final RaiseTicketHelpdeskRepositoryImpl helpdeskRepositoryImpl =
    RaiseTicketHelpdeskRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        helpdeskCreateTicketApi: RaiseTicketHelpdeskCreateTicketApi(MockDio()));

    RaiseTicketHelpDeskBloc(
        helpdeskRepository:helpdeskRepositoryImpl
    );
    final List<XFile> files = [
      XFile("test/resources/test_image.png")
    ];

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MediaWidget(files,onDeleted: (value, files) {
      }) ,
    );





    await tester.pumpWidget(widget);
    for (final element in find.byType(ListView).evaluate()) {
      await tester.tapAt(tester.getCenter(find.byWidget(element.widget)));
    }
    await tester.pumpAndSettle(const Duration(milliseconds: 200));

    final gestureDetector = find.byKey(Key("gesture_detector"));
    expect(gestureDetector, findsOneWidget);
    // Tap the first dropdown to open the menu
    await tester.tap(gestureDetector);
    await tester.pumpAndSettle();

    final listViewFinder = find.byType(ListView);
    expect(listViewFinder, findsOneWidget);
  });
}