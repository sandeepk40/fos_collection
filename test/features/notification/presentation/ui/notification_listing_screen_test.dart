import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "package:flutter/material.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:fos_collection/features/notifications/presentation/bloc/notification_bloc.dart";
import "package:fos_collection/features/notifications/presentation/ui/notification_listing_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../../disposition/record_ptp/mock_data/mock_view_soa_data.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockDio extends Mock implements Dio {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

class MockNotificationsDataSource extends Mock
    implements NotificationsDbDataSource {}

void main() {
  late MockNotificationsRepository mockNotificationsRepository;
  late MockNotificationsDataSource mockNotificationsSource;
  late MockAccountDetailsRepository mockAccountDetailsRepository;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockNotificationsRepository = MockNotificationsRepository();
    mockNotificationsSource = MockNotificationsDataSource();
    mockAccountDetailsRepository = MockAccountDetailsRepository();
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("Notification Page Test", (WidgetTester tester) async {
    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: mockNotificationsRepository,
        accountDetailsRepository: mockAccountDetailsRepository,
        notificationSource: mockNotificationsSource);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc,
          child: NotificationListingScreenView()),
    );

    await tester.pumpWidget(widget);
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    final backButton = find.byType(IconButton).first;
    await tester.tap(backButton);
    await tester.pumpAndSettle();
    // expect(find.byType(IconButton).first, findsWidgets);
  });
}
