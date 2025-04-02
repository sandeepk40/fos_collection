import "dart:convert";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/utils/user_session_info.dart";

import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";

import "package:fos_collection/features/helpdesk/helpdesk/data/datasource/helpdesk_ticket_api.dart";
import "package:fos_collection/features/helpdesk/helpdesk/data/model/helpdesk_get_ticket_response_model.dart";
import "package:fos_collection/features/helpdesk/helpdesk/data/repository_impl/helpdesk_repository_impl.dart";
import "package:fos_collection/features/helpdesk/helpdesk/presentation/bloc/helpdesk_ticket_bloc.dart";
import "package:fos_collection/features/helpdesk/helpdesk/presentation/ui/components/helpdesk_ticket_widget.dart";
import "package:fos_collection/features/helpdesk/helpdesk/presentation/ui/helpdesk_ticket_actions.dart";
import "package:fos_collection/features/helpdesk/helpdesk/presentation/ui/helpdesk_ticket_screen.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../common/testable_widget_wrapper.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockHelpdeskTicketApi extends Mock implements HelpdeskTicketApi {
  @override
  Future<HelpdeskGetTicketResponseModel> getTicket(
      {required String email}) async {
    final value = HelpdeskGetTicketResponseModel(
        status: "success", data: Data(listOfTickets: testHelpdeckTicketList));
    return Future.value(value);
  }
}

class MockHelpdeskTicketNoDataApi extends Mock implements HelpdeskTicketApi {
  @override
  Future<HelpdeskGetTicketResponseModel> getTicket(
      {required String email}) async {
    final value = HelpdeskGetTicketResponseModel(
        status: "success", data: Data(listOfTickets: []));
    return Future.value(value);
  }
}

class MockHelpdeskActions extends Mock implements HelpdeskActions {
  @override
  Future<void> onHelpDeskKebabMenuTap(BuildContext context,
      {required bool isBusiness}) async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  Future<void> navigateToTicketDetail(BuildContext context, String ticketId,
      {required bool isBusiness}) async {
    collectionGlobalNavigatorKey.currentState?.push(ticketDetailScreen);
  }
}

class MockHelpdeskTicketFailedApi extends Mock implements HelpdeskTicketApi {
  @override
  Future<HelpdeskGetTicketResponseModel> getTicket(
      {required String email}) async {
    final value = HelpdeskGetTicketResponseModel.fromJson(json.decode('''{
    "status": "failure",
    "data": null }'''));
    return Future.value(value);
  }
}

List<HelpdeskTicketData> testHelpdeckTicketList = [
  HelpdeskTicketData(
      createdOn: "10 May 2022",
      ticketId: 7622322,
      status: "OPEN",
      issueType: "Account Allocated",
      issueSubType: "Glich in success"),
  HelpdeskTicketData(
      createdOn: "09 January 2023",
      ticketId: 7626276,
      issueType: "cubit post",
      status: "OPEN",
      issueSubType: "Glich in System"),
  HelpdeskTicketData(
      createdOn: "24 Feb 2023",
      ticketId: 7677746,
      status: "RESOLVED",
      issueType: "Lack callback",
      issueSubType: "past falure"),
  HelpdeskTicketData(
      createdOn: "09 May 2023",
      status: "RESOLVED",
      ticketId: 7626276,
      issueType: "Lack keyc",
      issueSubType: "secuirtr"),
  HelpdeskTicketData(
      createdOn: "10 May 2022",
      ticketId: 7622322,
      status: "RESOLVED",
      issueType: "Account Allocated",
      issueSubType: "Glich in success"),
  HelpdeskTicketData(
      createdOn: "09 January 2023",
      ticketId: 7626279,
      issueType: "cubit post",
      status: "OPEN",
      issueSubType: "Glich in System")
];

class MockStorage extends Mock implements Storage {
  @override
  Future getItem({required String key}) {
    return Future.value("");
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockSystemStatusManagerData extends Mock
    implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [];
  }

  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }
}

class MockRecordPtpSystemStatusManagerDataWithOption extends Mock
    implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [RestrictionType.autoTimeZone];
  }

  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }
}

void main() {
  late UserSessionInfo userSessionInfo;

  void locationPluginMethod() {
    final geolocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(geolocatorChannel, (methodCall) async {
      if (methodCall.method == "getCurrentPosition") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void checkNetwork() {
    final connectivityChannel =
        MethodChannel("dev.fluttercommunity.plus/connectivity");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(connectivityChannel, (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    locationPluginMethod();

    checkNetwork();
    userSessionInfo = UserSessionInfo();
  });

  testWidgets("Helpdesk Screen Intial State with Open Ticket",
      (WidgetTester tester) async {
    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
        HelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskTicketApi: MockHelpdeskTicketApi());

    HelpDeskTicketBloc helpDeskTicketBloc = HelpDeskTicketBloc(
      helpdeskRepository: helpdeskRepositoryImpl,
    );
    userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "test@test.com");

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskTicketBloc>(
        create: (_) => helpDeskTicketBloc..add(GetUserTicketEvent()),
        child: HelpDeskView(helpdeskActions: MockHelpdeskActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byIcon(FOSIcons.kebab_menu));
    await tester.pumpAndSettle();
    // Click on Helpdesk
    final helpDeskMenu = find.text("Raise a Ticket").last;
    await tester.tap(helpDeskMenu);
    await tester.tap(find.byType(IconButton).first, warnIfMissed: false);
  });

  testWidgets("Helpdesk Screen Intial State with Resolved Ticket",
      (WidgetTester tester) async {
    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
        HelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskTicketApi: MockHelpdeskTicketApi());

    HelpDeskTicketBloc helpDeskTicketBloc =
        HelpDeskTicketBloc(helpdeskRepository: helpdeskRepositoryImpl);
    userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "test@test.com");

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskTicketBloc>(
        create: (_) => helpDeskTicketBloc..add(GetUserTicketEvent()),
        child: HelpDeskView(helpdeskActions: MockHelpdeskActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byType(Tab).last);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Helpdesk Screen Intial State with Open Ticket with Technical error",
      (WidgetTester tester) async {
    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
        HelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskTicketApi: MockHelpdeskTicketFailedApi());

    HelpDeskTicketBloc helpDeskTicketBloc =
        HelpDeskTicketBloc(helpdeskRepository: helpdeskRepositoryImpl);
    userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "test@test.com");

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskTicketBloc>(
        create: (_) => helpDeskTicketBloc..add(GetUserTicketEvent()),
        child: HelpDeskView(helpdeskActions: MockHelpdeskActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Helpdesk Screen Intial State with Empty Tickets",
      (WidgetTester tester) async {
    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
        HelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskTicketApi: MockHelpdeskTicketNoDataApi());

    HelpDeskTicketBloc helpDeskTicketBloc =
        HelpDeskTicketBloc(helpdeskRepository: helpdeskRepositoryImpl);
    userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "test@test.com");

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskTicketBloc>(
        create: (_) => helpDeskTicketBloc..add(GetUserTicketEvent()),
        child: HelpDeskView(helpdeskActions: MockHelpdeskActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Helpdesk Screen Intial State, click on RaiseATicket Button",
      (WidgetTester tester) async {
    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
        HelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskTicketApi: MockHelpdeskTicketApi());

    HelpDeskTicketBloc helpDeskTicketBloc = HelpDeskTicketBloc(
      helpdeskRepository: helpdeskRepositoryImpl,
    );
    userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "test@test.com");

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskTicketBloc>(
        create: (_) => helpDeskTicketBloc..add(GetUserTicketEvent()),
        child: HelpDeskView(helpdeskActions: MockHelpdeskActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byType(OutlinedButtonWidget));
  });

  testWidgets("Helpdesk Screen Intial State, click on Ticket",
      (WidgetTester tester) async {
    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
        HelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskTicketApi: MockHelpdeskTicketApi());

    HelpDeskTicketBloc helpDeskTicketBloc = HelpDeskTicketBloc(
      helpdeskRepository: helpdeskRepositoryImpl,
    );
    userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "test@test.com");

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskTicketBloc>(
        create: (_) => helpDeskTicketBloc..add(GetUserTicketEvent()),
        child: HelpDeskView(helpdeskActions: MockHelpdeskActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byType(TicketCard).first);
  });

  testWidgets("Helpdesk Screen with no user email found",
      (WidgetTester tester) async {
    final HelpdeskRepositoryImpl helpdeskRepositoryImpl =
        HelpdeskRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            helpdeskTicketApi: MockHelpdeskTicketApi());

    HelpDeskTicketBloc helpDeskTicketBloc = HelpDeskTicketBloc(
      helpdeskRepository: helpdeskRepositoryImpl,
    );
    userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "");

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<HelpDeskTicketBloc>(
        create: (_) => helpDeskTicketBloc..add(GetUserTicketEvent()),
        child: HelpDeskView(helpdeskActions: MockHelpdeskActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });
}
