import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "package:flutter/material.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/notifications/data/repository_impl/notifications_repository_impl.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:fos_collection/features/notifications/presentation/bloc/notification_bloc.dart";
import "package:fos_collection/features/notifications/presentation/ui/notification_listing_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../../disposition/record_ptp/mock_data/mock_view_soa_data.dart";
import "../mock_data/mock_notification_data_remote_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockDio extends Mock implements Dio {}

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

class MockNotificationsDataSource extends Mock
    implements NotificationsDbDataSource {}

void main() {
  late MockNotificationsRepository mockNotificationsRepository;
  late MockNotificationsDataSource mockNotificationsSource;
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late NotificationsRepositoryImpl notificationsRepositoryImpl;
  late MockNavigatorObserver mockNavigatorObserver;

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

  testWidgets("Notification Page With Data", (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
    MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView()),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

  });
}
