import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/components/custom_button.dart";
import "package:fos_collection/core/components/custom_radio_button.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/allocated_account_list_widget.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/cloud_telephony/widget/call_widget.dart";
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
  late MockOnlineCallApi mockOnlineCallApi;
  late MockOnlineCallFailureApi mockOnlineCallFailureApi;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late OnlineCallRepositoryImpl onlineCallRepositoryFailImpl;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;
  late CallStatusRepositoryImpl callStatusRepositoryFailImpl;
  late MockCallStatusCompletedApi mockCallStatusCompletedApi;
  late MockCallStatusFailureApi mockCallStatusFailureApi;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    checkNetwork();

    mockOnlineCallApi = MockOnlineCallApi();
    mockOnlineCallFailureApi = MockOnlineCallFailureApi();
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoConnected(),
        onlineCallApi: mockOnlineCallApi);
    onlineCallRepositoryFailImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoConnected(),
        onlineCallApi: mockOnlineCallFailureApi);
    mockCallStatusCompletedApi = MockCallStatusCompletedApi();
    mockCallStatusFailureApi = MockCallStatusFailureApi();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoConnected(),
        callStatusInfoApi: mockCallStatusCompletedApi);
    callStatusRepositoryFailImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfoConnected(),
        callStatusInfoApi: mockCallStatusFailureApi);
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

  testWidgets(
      "Shows snackbar on CloudTelephonyStateStatus.failure or CloudTelephonyStateStatus.callFailure",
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
      onlineCallRepo: onlineCallRepositoryFailImpl,
      callStatusRepository: callStatusRepositoryFailImpl,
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

    cloudTelephonyBloc.emit(CloudTelephonyDataState(
        status: CloudTelephonyStateStatus.noDataFound, message: kFailedText));
    // Wait for animations to complete
    await tester.pumpAndSettle();
    // Assert
    expect(find.text(kFailedText), findsOneWidget);
  });

  testWidgets("Shows snackbar on CloudTelephonyStateStatus.noDataFound",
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
      onlineCallRepo: onlineCallRepositoryFailImpl,
      callStatusRepository: callStatusRepositoryFailImpl,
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

    // Trigger the noDataFound state
    cloudTelephonyBloc.emit(CloudTelephonyDataState(
        status: CloudTelephonyStateStatus.noDataFound,
        message: noAgentDetailFound));

    await tester.pump();
    await tester.pumpAndSettle();

    // Assert
    expect(find.text(noAgentDetailFound), findsOneWidget);
  });

  testWidgets(
      "Shows contact list bottom sheet on CloudTelephonyStateStatus.contactListBottomSheet",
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
      onlineCallRepo: onlineCallRepositoryFailImpl,
      callStatusRepository: callStatusRepositoryFailImpl,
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
    // Trigger the contactListBottomSheet state
    cloudTelephonyBloc.emit(CloudTelephonyDataState(
      status: CloudTelephonyStateStatus.contactListBottomSheet,
      contactNumberListEntity: [],
    ));

    // Wait for animations to complete
    await tester.pump();
    await tester.pumpAndSettle();

    // Assert that showModalBottomSheet is called
    expect(find.byType(ContactListBottomSheet), findsOneWidget);
  });

  late MockNavigatorObserver mockNavigatorObserver;

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact - show bottom sheet",
      (WidgetTester tester) async {
    loggedInUserMobileNumber = "9876543211";

    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            callStatusInfoApi: mockCallStatusApi);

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

    final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (context) => myCalendarBloc
                  ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
            BlocProvider(create: (context) => cloudTelephonyBloc),
          ],
          child: CalendarView(calendarScreenActions: MockMyCalendarActions()),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(MyCalendarWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(MyCalendarWidgetKeys.calendarView), findsOneWidget);
    expect(
        find.byKey(MyCalendarWidgetKeys.calendarListingView), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("AllocatedAccount - Cloud Telephony - No Data",
      (WidgetTester tester) async {
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            callStatusInfoApi: mockCallStatusApi);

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

    final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository());

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (context) => myCalendarBloc
                  ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
            BlocProvider(create: (context) => cloudTelephonyBloc),
          ],
          child: CalendarView(calendarScreenActions: MockMyCalendarActions()),
        ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact-Call Started-Call Completed ",
      (WidgetTester tester) async {
    loggedInUserMobileNumber = "9876543211";
    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            callStatusInfoApi: mockCallStatusApi);

    final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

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

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (context) => myCalendarBloc
                  ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
            BlocProvider(create: (context) => cloudTelephonyBloc),
          ],
          child: CalendarView(calendarScreenActions: MockMyCalendarActions()),
        ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact-Call Not Connected ",
      (WidgetTester tester) async {
    loggedInUserMobileNumber = "9876543211";

    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApiNotConnected mockCallStatusApiNotConnected =
        MockCallStatusApiNotConnected();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            callStatusInfoApi: mockCallStatusApiNotConnected);

    final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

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

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (context) => myCalendarBloc
                  ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
            BlocProvider(create: (context) => cloudTelephonyBloc),
          ],
          child: CalendarView(calendarScreenActions: MockMyCalendarActions()),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "AllocatedAccount - Cloud Telephony - Multiple Contact-Call Failure ",
      (WidgetTester tester) async {
    loggedInUserMobileNumber = "9876543211";

    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusFailureApi mockCallStatusFailureApi =
        MockCallStatusFailureApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            callStatusInfoApi: mockCallStatusFailureApi);

    final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfoConnected(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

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

    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (context) => myCalendarBloc
                  ..add(AllocatedAccountsApiEvent(date: DateTime.now()))),
            BlocProvider(create: (context) => cloudTelephonyBloc),
          ],
          child: CalendarView(calendarScreenActions: MockMyCalendarActions()),
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AllocatedAccountsListWidget), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final accountCard = find
        .byKey(AllocatedAccountsWidgetKeys.accountCardKey, skipOffstage: false)
        .first;
    expect(accountCard, findsOneWidget);
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle();
  });
}
