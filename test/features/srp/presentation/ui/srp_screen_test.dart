import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_icon_button_widget.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/components/custom_button.dart";
import "package:fos_collection/core/components/custom_radio_button.dart";
import "package:fos_collection/core/utils/user_session_info.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/cloud_telephony/widget/call_widget.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/srp/data/repository_impl/srp_repository_impl.dart";
import "package:fos_collection/features/srp/presentation/bloc/srp_bloc.dart";
import "package:fos_collection/features/srp/presentation/ui/components/srp_item_bottom_sheet.dart";
import "package:fos_collection/features/srp/presentation/ui/srp_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../srp/mock_data/mock_srp_data_source.dart";
import "../../../common/testable_widget_wrapper.dart";

void main() {
  late SRPRepositoryImpl srpRepositoryImpl;
  late UserSessionInfo userSessionInfo;

  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()),
      allocatedAccountsRepository: MockAllocatedAccountsRepository());

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    userSessionInfo = UserSessionInfo();
    userSessionInfo.userInfoEntity = UserInfoEntity(mobileNo: "9876543211");
  });

  testWidgets("Load SRP Screen", (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
    await tester.pumpAndSettle();

    expect(find.byType(SRPItemBottomSheet), findsOneWidget);
    expect(find.byType(CallWidget), findsOneWidget);
  });

  testWidgets(
      "SRP Screen - Cloud Telephony - Multiple Contact - show bottom sheet",
      (WidgetTester tester) async {
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
      connectivityInfo: MockNetworkConnectivityInfo(),
      onlineCallRepo: callRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
    );

    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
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
  });

  testWidgets("SRP Screen - Cloud Telephony - No Data",
      (WidgetTester tester) async {
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
      connectivityInfo: MockNetworkConnectivityInfo(),
      onlineCallRepo: callRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
    );

    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPNoContactDataApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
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
      "SRP Screen - Cloud Telephony - Multiple Contact-Call Started-Call Completed ",
      (WidgetTester tester) async {
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApi mockCallStatusApi = MockCallStatusApi();

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
      connectivityInfo: MockNetworkConnectivityInfo(),
      onlineCallRepo: callRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
    );

    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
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
      "SRP Screen - Cloud Telephony - Multiple Contact-Call Not Connected ",
      (WidgetTester tester) async {
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusApiNotConnected mockCallStatusApiNotConnected =
        MockCallStatusApiNotConnected();

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApiNotConnected);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
      connectivityInfo: MockNetworkConnectivityInfo(),
      onlineCallRepo: callRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
    );

    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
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

  testWidgets("SRP Screen - Cloud Telephony - Multiple Contact-Call Failure ",
      (WidgetTester tester) async {
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusFailureApi mockCallStatusFailureApi =
        MockCallStatusFailureApi();

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusFailureApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
      connectivityInfo: MockNetworkConnectivityInfo(),
      onlineCallRepo: callRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
    );

    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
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

  testWidgets("SRP Screen - Cloud Telephony - single Contact-Call Failure ",
      (WidgetTester tester) async {
    final MockOnlineCallApi mockOnlineCallApi = MockOnlineCallApi();
    final MockCallStatusFailureApi mockCallStatusFailureApi =
        MockCallStatusFailureApi();

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusFailureApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
      connectivityInfo: MockNetworkConnectivityInfo(),
      onlineCallRepo: callRepositoryImpl,
      callStatusRepository: callStatusRepositoryImpl,
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
    );

    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSingleContactDataApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
    await tester.pumpAndSettle();

    final callWidget = find.byType(CallWidget).first;
    expect(callWidget, findsOneWidget);
    await tester.pumpAndSettle();

    final callIcon = find.byIcon(FOSIcons.phone_icon).first;
    expect(callIcon, findsOneWidget);
    await tester.tap(callIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Load SRP Screen With Tap On Allocated Account Card",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
    await tester.pumpAndSettle();

    //TODO:- Sanjay need to fix
    // final accountCard = find.byType(AllocatedAccountCard).first;
    // await tester.tap(accountCard);
    // await tester.pumpAndSettle();
    // expect(find.byType(Container), findsOneWidget);
  });

  testWidgets("Load SRP Screen With Tap On Navigate Button in iOS",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
    await tester.pumpAndSettle();

    final navigateButton = find.byType(FilledIconButtonWidget).first;
    await tester.tap(navigateButton);
    await tester.pumpAndSettle();
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets("Load SRP Screen With Tap On Navigate Button in Android",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
    await tester.pumpAndSettle();

    final navigateButton = find.byType(FilledIconButtonWidget).first;
    await tester.tap(navigateButton);
    await tester.pumpAndSettle();
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets("Load SRP Screen With Kebab Menu Tap",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    // Click on kebabMenu
    await tester.tap(find.byIcon(FOSIcons.kebab_menu));
    await tester.pumpAndSettle();

    // Click on Helpdesk
    final helpDeskMenu = find.text("Raise a Ticket").first;
    await tester.tap(helpDeskMenu);
    await tester.pumpAndSettle();
    expect(find.byType(Container), findsOneWidget);
  });

  testWidgets("Load SRP Screen With Back Button Tap",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    // Click on kebabMenu
    await tester.tap(find.byIcon(FOSIcons.back_icon));
    await tester.pumpAndSettle();
  });

  testWidgets("Load SRP Screen With Swipe Down The Bottom Sheet Widget",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
    await tester.pumpAndSettle();
    srpBloc.add(OnSRPBottomSheetSwipeEvent(isSwipeUp: true));
    await tester.pumpAndSettle();
  });

  testWidgets("Load SRP Screen With Page View Change",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPSuccessApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    srpBloc.add(AddMarkerOnMapEvent());
    await tester.pumpAndSettle();
    srpBloc.add(OnSRPBottomSheetCardChangeEvent(activeCardPage: 1));
    await tester.pumpAndSettle();
  });

  testWidgets("Load SRP Screen With Failure", (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPFailureApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Load SRP Screen With Timeout Failure Popup - Ok Button Tap",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPTimeoutFailureApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final okButton = find.text("Ok");
    expect(okButton, findsOneWidget);
    await tester.tap(okButton);
    await tester.pumpAndSettle();
  });

  testWidgets("Load SRP Screen With Timeout Failure Popup - Close Button Tap",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPTimeoutFailureApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final closeButton = find.byIcon(Icons.close);
    expect(closeButton, findsOneWidget);
    await tester.tap(closeButton);
    await tester.pumpAndSettle();
  });

  testWidgets("Load SRP Screen With No Data Found",
      (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPNoDataApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Load SRP Screen With Exception", (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      srpApi: MockSRPWithExceptionApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Load SRP Screen With No Internet", (WidgetTester tester) async {
    srpRepositoryImpl = SRPRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfoWithNoInternet(),
      srpApi: MockSRPNoDataApi(),
    );
    final SRPBloc srpBloc = SRPBloc(
        srpRepository: srpRepositoryImpl,
        locationHelper: MockLocationHelper(),
        directionsRepository: MockDirectionsRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<SRPBloc>(create: (_) => srpBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: SRPScreenView(srpScreenActions: MockSRPScreenActions()),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });
}
