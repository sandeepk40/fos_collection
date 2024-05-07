import "package:flutter/material.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/datasource/raise_helpdesk_ticket_api.dart";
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

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {
  @override
  Future<UserInfoEntity> getUserInfo() {
    return Future.value(UserInfoEntity(emailId: "xyz@xyz.com"));
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("Media Widget Actions Test", (WidgetTester tester) async {
    final RaiseTicketHelpdeskRepositoryImpl helpdeskRepositoryImpl =
        RaiseTicketHelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskCreateTicketApi: RaiseHelpdeskTicketApi(MockDio()));

    RaiseTicketHelpDeskBloc(
        helpdeskRepository: helpdeskRepositoryImpl,
        userInfoRepo: MockUserInfoRepository());
    final List<XFile> files = [XFile("test/resources/test_image.png")];

    int deletedIndex = -1;

    void onDelete(int index, List<XFile> fileList) {
      deletedIndex = index;
    }

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MediaWidget(files, onDeleted: onDelete),
    );

    await tester.pumpWidget(widget);
    for (final element in find.byType(ListView).evaluate()) {
      await tester.tapAt(tester.getCenter(find.byWidget(element.widget)));
    }
    await tester.pumpAndSettle(const Duration(milliseconds: 200));

    final gestureDetector = find.byIcon(Icons.more_horiz);
    // expect(gestureDetector, findsOneWidget);
    // Tap the first dropdown to open the menu
    await tester.tap(gestureDetector);
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog).first, findsOneWidget);

    final yesButton = find.byType(ElevatedButton).first;
    expect(yesButton, findsOneWidget);

    await tester.tap(yesButton);
    await tester.pumpAndSettle();

    expect(deletedIndex, 0);

    final listViewFinder = find.byType(ListView);
    expect(listViewFinder, findsOneWidget);
  });
}
