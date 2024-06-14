import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "package:database/collection/notifications/tables/collections_notifications_db.dart";
import "package:flutter/material.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/notifications/data/repository_impl/notifications_repository_impl.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:fos_collection/features/notifications/presentation/bloc/notification_bloc.dart";
import "package:fos_collection/features/notifications/presentation/ui/component/un_read_notification_widget.dart";
import "package:fos_collection/features/notifications/presentation/ui/notification_listing_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../../disposition/record_ptp/mock_data/mock_view_soa_data.dart";
import "../mock_data/mock_notification_data_remote_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockDio extends Mock implements Dio {}

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

class MockNotificationsDataSource extends Mock
    implements NotificationsDbDataSource {
  MockNotificationsDataSource(int databaseSchemaVersion);
}

class FakeCollectionsNotificationsDB extends Fake
    implements CollectionsNotificationsDB {}

class MockAllocatedAccountsDbDataSource extends Mock
    implements AllocatedAccountsDbDataSource {
  MockAllocatedAccountsDbDataSource(int databaseSchemaVersion);
}

void main() {
  late MockNotificationsRepository mockNotificationsRepository;
  late MockNotificationsDataSource mockNotificationsSource;
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late NotificationsRepositoryImpl notificationsRepositoryImpl;
  late MockNavigatorObserver mockNavigatorObserver;
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late MockAllocatedAccountsDbDataSource mockAllocatedAccountsDbDataSource;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeCollectionsNotificationsDB());
    mockNotificationsRepository = MockNotificationsRepository();
    mockNotificationsSource =
        MockNotificationsDataSource(databaseSchemaVersion);
    mockAllocatedAccountsDbDataSource =
        MockAllocatedAccountsDbDataSource(databaseSchemaVersion);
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

  testWidgets("Notifications => Save into Local DB/Fetch from Local DB",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getNotificationsDB());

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

  testWidgets("Notifications => Delete from Local DB",
      (WidgetTester tester) async {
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

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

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

  testWidgets("Notification api failure", (WidgetTester tester) async {
    MockNotificationsFailureApi mockNotificationsFailureApi =
        MockNotificationsFailureApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsFailureApi);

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
  });

  testWidgets(
      "Notifications => SR_VISIT_COMPLETE(Supervisor review completed) onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getNotificationsDB());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Notifications => SR_VISIT_COMPLETE(Supervisor Joint visit) onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getSRVisitStatusDB1());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Notifications => ABM_ACM_SR_VISIT(Supervisor Joint/Self visit) onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getABMACMSRVisitDB());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Notifications => NACH_NOTIFICATIONS(Success/Pending/Declined) onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getNACHTypeDB());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Notifications => allocationuser onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getAllocatedUserDB());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Notifications => HELPDESK onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getHelpDeskDB());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Notifications => RECEIPT_WITH_ERROR onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);
    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: mockAccountDetailsRepository,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getReceiptWithErrorDB());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Notifications => DISPOSITION_LINKED_LOANS onTap Notification card",
      (WidgetTester tester) async {
    MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
    MockAccountDetailsApi mockAccountDetailsApi = MockAccountDetailsApi();
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
        notificationsDbDataSource: mockNotificationsSource,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationsApi: mockNotificationsSuccessApi);

    accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi,
        accountListingDbDataSource: mockAllocatedAccountsDbDataSource);

    final NotificationBloc notificationBloc = NotificationBloc(
        notificationsRepository: notificationsRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        networkConnectivityInfo: MockNetworkConnectivityInfo(),
        notificationSource: mockNotificationsSource);

    mockNavigatorObserver = MockNavigatorObserver();

    when(() => mockNotificationsSource.deleteOldNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationsSource.saveGroupNotifications(any()))
        .thenAnswer((_) => true);

    when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
        .thenAnswer((_) => getDispositionLinkedLoanNotificationTypeDB());

    when(() => mockNotificationsSource.markNotificationsAsRead(any()))
        .thenAnswer((_) => Future.value(true));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<NotificationBloc>(
          create: (_) => notificationBloc..add(GetInitialValues()),
          child: NotificationListingScreenView(
            notificationListingScreenActions:
                MockNotificationListingScreenActions(),
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(NotificationListingScreenView), findsWidgets);

    expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
    final notificationTap = find.byType(GestureDetector).first;
    expect(notificationTap, findsOneWidget);
    await tester.tap(notificationTap);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Notifications => ACCOUNT_LINKED_LOANS onTap Notification card",
          (WidgetTester tester) async {
        MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
        MockAccountDetailsApi mockAccountDetailsApi = MockAccountDetailsApi();
        notificationsRepositoryImpl = NotificationsRepositoryImpl(
            notificationsDbDataSource: mockNotificationsSource,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationsApi: mockNotificationsSuccessApi);

        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            accountDetailsApi: mockAccountDetailsApi,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource);

        final NotificationBloc notificationBloc = NotificationBloc(
            notificationsRepository: notificationsRepositoryImpl,
            accountDetailsRepository: accountDetailsRepositoryImpl,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationSource: mockNotificationsSource);

        mockNavigatorObserver = MockNavigatorObserver();

        when(() => mockNotificationsSource.deleteOldNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
            .thenAnswer((_) => Future.value(true));

        when(() => mockNotificationsSource.saveGroupNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
            .thenAnswer((_) => getAccountLinkedLoanNotificationTypeDB());

        when(() => mockNotificationsSource.markNotificationsAsRead(any()))
            .thenAnswer((_) => Future.value(true));

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<NotificationBloc>(
              create: (_) => notificationBloc..add(GetInitialValues()),
              child: NotificationListingScreenView(
                notificationListingScreenActions:
                MockNotificationListingScreenActions(),
              )),
        );

        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.byType(NotificationListingScreenView), findsWidgets);

        expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
        final notificationTap = find.byType(GestureDetector).first;
        expect(notificationTap, findsOneWidget);
        await tester.tap(notificationTap);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
      });

  testWidgets(
      "Notifications => DATAMART_LINKED_LOANS With NPA onTap Notification card",
          (WidgetTester tester) async {
        MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
        MockAccountDetailsApi mockAccountDetailsApi = MockAccountDetailsApi();
        notificationsRepositoryImpl = NotificationsRepositoryImpl(
            notificationsDbDataSource: mockNotificationsSource,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationsApi: mockNotificationsSuccessApi);

        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            accountDetailsApi: mockAccountDetailsApi,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource);

        final NotificationBloc notificationBloc = NotificationBloc(
            notificationsRepository: notificationsRepositoryImpl,
            accountDetailsRepository: accountDetailsRepositoryImpl,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationSource: mockNotificationsSource);

        mockNavigatorObserver = MockNavigatorObserver();

        when(() => mockNotificationsSource.deleteOldNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
            .thenAnswer((_) => Future.value(true));

        when(() => mockNotificationsSource.saveGroupNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
            .thenAnswer((_) => getDatamartLinkedLoanNotificationTypeWithNPADB());

        when(() => mockNotificationsSource.markNotificationsAsRead(any()))
            .thenAnswer((_) => Future.value(true));

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<NotificationBloc>(
              create: (_) => notificationBloc..add(GetInitialValues()),
              child: NotificationListingScreenView(
                notificationListingScreenActions:
                MockNotificationListingScreenActions(),
              )),
        );

        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.byType(NotificationListingScreenView), findsWidgets);

        expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
        final notificationTap = find.byType(GestureDetector).first;
        expect(notificationTap, findsOneWidget);
        await tester.tap(notificationTap);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
      });

  testWidgets(
      "Notifications => DATAMART_LINKED_LOANS onTap Notification card",
          (WidgetTester tester) async {
        MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
        MockAccountDetailsApi mockAccountDetailsApi = MockAccountDetailsApi();
        notificationsRepositoryImpl = NotificationsRepositoryImpl(
            notificationsDbDataSource: mockNotificationsSource,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationsApi: mockNotificationsSuccessApi);

        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            accountDetailsApi: mockAccountDetailsApi,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource);

        final NotificationBloc notificationBloc = NotificationBloc(
            notificationsRepository: notificationsRepositoryImpl,
            accountDetailsRepository: accountDetailsRepositoryImpl,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationSource: mockNotificationsSource);

        mockNavigatorObserver = MockNavigatorObserver();

        when(() => mockNotificationsSource.deleteOldNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
            .thenAnswer((_) => Future.value(true));

        when(() => mockNotificationsSource.saveGroupNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
            .thenAnswer((_) => getDatamartLinkedLoanNotificationTypeDB());

        when(() => mockNotificationsSource.markNotificationsAsRead(any()))
            .thenAnswer((_) => Future.value(true));

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<NotificationBloc>(
              create: (_) => notificationBloc..add(GetInitialValues()),
              child: NotificationListingScreenView(
                notificationListingScreenActions:
                MockNotificationListingScreenActions(),
              )),
        );

        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.byType(NotificationListingScreenView), findsWidgets);

        expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
        final notificationTap = find.byType(GestureDetector).first;
        expect(notificationTap, findsOneWidget);
        await tester.tap(notificationTap);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
      });

  testWidgets(
      "Notifications => PAYMENT_LINKED_LOAN onTap Notification card",
          (WidgetTester tester) async {
        MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
        MockAccountDetailsApi mockAccountDetailsApi = MockAccountDetailsApi();
        notificationsRepositoryImpl = NotificationsRepositoryImpl(
            notificationsDbDataSource: mockNotificationsSource,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationsApi: mockNotificationsSuccessApi);

        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            accountDetailsApi: mockAccountDetailsApi,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource);

        final NotificationBloc notificationBloc = NotificationBloc(
            notificationsRepository: notificationsRepositoryImpl,
            accountDetailsRepository: accountDetailsRepositoryImpl,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationSource: mockNotificationsSource);

        mockNavigatorObserver = MockNavigatorObserver();

        when(() => mockNotificationsSource.deleteOldNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
            .thenAnswer((_) => Future.value(true));

        when(() => mockNotificationsSource.saveGroupNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
            .thenAnswer((_) => getPaymentLinkedLoanNotificationTypeDB());

        when(() => mockNotificationsSource.markNotificationsAsRead(any()))
            .thenAnswer((_) => Future.value(true));

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<NotificationBloc>(
              create: (_) => notificationBloc..add(GetInitialValues()),
              child: NotificationListingScreenView(
                notificationListingScreenActions:
                MockNotificationListingScreenActions(),
              )),
        );

        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.byType(NotificationListingScreenView), findsWidgets);

        expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
        final notificationTap = find.byType(GestureDetector).first;
        expect(notificationTap, findsOneWidget);
        await tester.tap(notificationTap);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
      });

  testWidgets(
      "Notifications => REJECTED_PIS onTap Notification card",
          (WidgetTester tester) async {
        MockNotificationsSuccessApi mockNotificationsSuccessApi =
        MockNotificationsSuccessApi();
        MockAccountDetailsApi mockAccountDetailsApi = MockAccountDetailsApi();
        notificationsRepositoryImpl = NotificationsRepositoryImpl(
            notificationsDbDataSource: mockNotificationsSource,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationsApi: mockNotificationsSuccessApi);

        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            accountDetailsApi: mockAccountDetailsApi,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource);

        final NotificationBloc notificationBloc = NotificationBloc(
            notificationsRepository: notificationsRepositoryImpl,
            accountDetailsRepository: accountDetailsRepositoryImpl,
            networkConnectivityInfo: MockNetworkConnectivityInfo(),
            notificationSource: mockNotificationsSource);

        mockNavigatorObserver = MockNavigatorObserver();

        when(() => mockNotificationsSource.deleteOldNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.deleteDuplicateNotifications(any()))
            .thenAnswer((_) => Future.value(true));

        when(() => mockNotificationsSource.saveGroupNotifications(any()))
            .thenAnswer((_) => true);

        when(() => mockNotificationsSource.fetchReceivedNotifications(any()))
            .thenAnswer((_) => getRejectedPisNotificationTypeDB());

        when(() => mockNotificationsSource.markNotificationsAsRead(any()))
            .thenAnswer((_) => Future.value(true));

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<NotificationBloc>(
              create: (_) => notificationBloc..add(GetInitialValues()),
              child: NotificationListingScreenView(
                notificationListingScreenActions:
                MockNotificationListingScreenActions(),
              )),
        );

        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.byType(NotificationListingScreenView), findsWidgets);

        expect(find.byType(UnReadNotificationCardWidget), findsWidgets);
        final notificationTap = find.byType(GestureDetector).first;
        expect(notificationTap, findsOneWidget);
        await tester.tap(notificationTap);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
      });
}
