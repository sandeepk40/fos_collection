import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/user/user_info_imports.dart";
import "package:fos_collection/features/my_calendar/data/repository_impl/week_view_calendar_repository_impl.dart";
import "package:fos_collection/features/my_calendar/domain/repositories/week_view_calendar_repository.dart";
import "package:fos_collection/features/my_calendar/my_calendar_widget_keys.dart";
import "package:fos_collection/features/my_calendar/presentation/bloc/my_calendar_bloc.dart";
import "package:fos_collection/features/my_calendar/presentation/ui/my_calendar_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:table_calendar/table_calendar.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_my_calendar_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void checkNetwork() {
  MethodChannel("dev.fluttercommunity.plus/connectivity")
      .setMockMethodCallHandler((MethodCall methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });

  MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo")
      .setMockMethodCallHandler((MethodCall methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    checkNetwork();
  });

  testWidgets("My Calendar Screen Intial Setup Heat Intensity Calendar",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        userInfoRepository: userInfoRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
        onlineCallRepo: MockOnlineCallRepository(),
        callStatusRepository: MockCallStatusRepository(),
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        allocatedAccountsRepository: accountsRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) =>
                myCalendarBloc..add(IntialHeatIntensityApiEvent())),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(
        find.byKey(MyCalendarWidgetKeys.calendarListingView), findsOneWidget);
  });

  testWidgets(
      "My Calendar Screen Intial Setup With Reportees Heat Intensity Calendar",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        userInfoRepository: MockUserInfoRepository(),
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) =>
                myCalendarBloc..add(IntialHeatIntensityApiEvent())),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(MyCalendarWidgetKeys.reporteesView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(
        find.byKey(MyCalendarWidgetKeys.calendarListingView), findsOneWidget);
  });

  testWidgets(
      "My Calendar Screen Intial Setup With Reportees and Click on DropDown",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        userInfoRepository: MockUserInfoRepository(),
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) =>
                myCalendarBloc..add(IntialHeatIntensityApiEvent())),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(MyCalendarWidgetKeys.reporteesView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(
        find.byKey(MyCalendarWidgetKeys.calendarListingView), findsOneWidget);

    final dropDownReportee = find.byKey(MyCalendarWidgetKeys.dropDownReportee);
    await tester.tap(dropDownReportee, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "My Calendar Screen Intial Setup With Reportees and show bottomsheet Reportees",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        userInfoRepository: MockUserInfoRepository(),
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) =>
                myCalendarBloc..add(IntialHeatIntensityApiEvent())),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(MyCalendarWidgetKeys.reporteesView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(
        find.byKey(MyCalendarWidgetKeys.calendarListingView), findsOneWidget);

    final dropDownReportee = find.byKey(MyCalendarWidgetKeys.dropDownReportee);
    await tester.tap(dropDownReportee, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(
        find.byKey(MyCalendarWidgetKeys.bottomSheetReportee), findsOneWidget);
  });

  testWidgets("Show bottomsheet Reportees and Click Reportee to show Data",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        userInfoRepository: MockUserInfoRepository(),
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) =>
                myCalendarBloc..add(IntialHeatIntensityApiEvent())),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(MyCalendarWidgetKeys.reporteesView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(
        find.byKey(MyCalendarWidgetKeys.calendarListingView), findsOneWidget);

    final dropDownReportee = find.byKey(MyCalendarWidgetKeys.dropDownReportee);
    await tester.tap(dropDownReportee, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(
        find.byKey(MyCalendarWidgetKeys.bottomSheetReportee), findsOneWidget);
  });

  testWidgets("My Calendar Screen Current Date With Day View",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        userInfoRepository: userInfoRepository,
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => myCalendarBloc
              ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
  });

  testWidgets("My Calendar Screen Change Calendar type to Day View",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        userInfoRepository: userInfoRepository,
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => myCalendarBloc),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.toggleButton), findsOneWidget);

    myCalendarBloc.add(ChangeCalendarFormat(
        currentCalendarFormat: CalendarFormat.week,
        toggleCalendarFormat: CalendarFormat.week,
        date: DateTime.now(),
        isToggleCalendar: true));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.calendarDayViewListing),
        findsOneWidget);
  });

  testWidgets("My Calendar Screen No data found for Particular Day",
      (WidgetTester tester) async {
    final MockAllocatedAccountApiNoData mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApiNoData();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        userInfoRepository: userInfoRepository,
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => myCalendarBloc),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.toggleButton), findsOneWidget);

    myCalendarBloc.add(ChangeCalendarFormat(
        currentCalendarFormat: CalendarFormat.week,
        toggleCalendarFormat: CalendarFormat.week,
        date: DateTime.now(),
        isToggleCalendar: true));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.noDataFound), findsOneWidget);
  });

  testWidgets("My Calendar Screen Api Failure for Day view",
      (WidgetTester tester) async {
    final MockAllocatedAccountFailure mockAllocatedAccountSuccessApi =
        MockAllocatedAccountFailure();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        userInfoRepository: userInfoRepository,
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => myCalendarBloc),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.toggleButton), findsOneWidget);

    myCalendarBloc.add(ChangeCalendarFormat(
        currentCalendarFormat: CalendarFormat.week,
        toggleCalendarFormat: CalendarFormat.week,
        date: DateTime.now(),
        isToggleCalendar: true));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.failureSnakbar), findsOneWidget);
  });

  testWidgets("My Calendar Screen Change Calendar Type to Week View",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository myCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockWeekViewCalendarApi());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        userInfoRepository: userInfoRepository,
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: myCalendarRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => myCalendarBloc
              ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.toggleButton), findsOneWidget);

    myCalendarBloc.add(ChangeCalendarFormat(
        currentCalendarFormat: CalendarFormat.week,
        toggleCalendarFormat: CalendarFormat.month,
        isToggleCalendar: true));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.calendarWeekViewListing),
        findsOneWidget);
  });

  testWidgets("My Calendar Screen No data Found for Particular Range Week View",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockMyCalendarApiNoData());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        userInfoRepository: userInfoRepository,
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => myCalendarBloc
              ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.toggleButton), findsOneWidget);

    myCalendarBloc.add(ChangeCalendarFormat(
        currentCalendarFormat: CalendarFormat.week,
        toggleCalendarFormat: CalendarFormat.month,
        date: DateTime.now(),
        startDate: DateTime.now(),
        endDate: DateTime.now(),
        isToggleCalendar: true));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.noDataFound), findsOneWidget);
  });

  testWidgets("My Calendar Screen Api Failure for week view",
      (WidgetTester tester) async {
    final MockAllocatedAccountApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepository accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);

    final WeekViewCalendarRepository weekViewCalendarRepository =
        WeekViewCalendarRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            weekViewCalendarApi: MockMyCalendarApiFailure());

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfoConnected(),
        userInfoApi: MockUserInfoApi(MockDio()));

    final MyCalendarBloc myCalendarBloc = MyCalendarBloc(
        userInfoRepository: userInfoRepository,
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        weekViewCalendarRepository: weekViewCalendarRepository,
        accountListingRepo: accountsRepositoryImpl);

    CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: MockOnlineCallRepository(),
      callStatusRepository: MockCallStatusRepository(),
      connectivityInfo: MockNetworkConnectivityInfoConnected(),
      allocatedAccountsRepository: accountsRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => myCalendarBloc
              ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
        BlocProvider(create: (context) => cloudTelephonyBloc),
      ],
      child: CalendarView(
        calendarScreenActions: MockMyCalendarActions(),
      ),
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.toggleButton), findsOneWidget);

    myCalendarBloc.add(ChangeCalendarFormat(
        currentCalendarFormat: CalendarFormat.week,
        toggleCalendarFormat: CalendarFormat.month,
        isToggleCalendar: true));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.failureSnakbar), findsOneWidget);
  });
}
