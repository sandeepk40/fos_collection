import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/dialog_box/custom_dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/deposition/common/components/deposition_card_widget.dart";
import "package:fos_collection/features/deposition/pis_details/data/datasource/remote/pis_details_api.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_request_model.dart";
import "package:fos_collection/features/deposition/pis_details/data/repository_imp/pis_details_repository_impl.dart";
import "package:fos_collection/features/deposition/pis_details/domain/entities/pis_details_entity.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/bloc/pis_details_bloc.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/ui/pis_details_screen.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/repository_imp/rectify_pis_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_pis_details_screen_api.dart";

class MockPISDetailsApi extends Mock implements PISDetailsApi {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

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

void main() {
  late PISDetailsRepositoryImpl pisDetailsRepository;
  late RectifyPisRepositoryImpl rectifyPisRepository;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockPISDetailsCreatedSuccessApi mockPisDetailsCreatedSuccessApi;
  late MockPISDetailsFailureApi mockPisDetailsFailureApi;
  late MockPISDetailsSuccessWithPendingStatusApi
      mockPisDetailsPendingSuccessApi;
  late MockPISDetailsSuccessWithRejectedStatusApi
      mockPISDetailsSuccessWithRejectedStatusApi;
  late MockPISDetailsSuccessWithCompletedStatusApi
      mockPISDetailsSuccessWithCompletedStatusApi;
  late MockRectifyPisSuccessApi mockRectifyPisSuccessApi;
  late MockRectifyPisFailureApi mockRectifyPisFailureApi;
  late MockPISDetailsActions mockActions;
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockPisDetailsCreatedSuccessApi = MockPISDetailsCreatedSuccessApi();
    mockPisDetailsPendingSuccessApi =
        MockPISDetailsSuccessWithPendingStatusApi();
    mockPISDetailsSuccessWithRejectedStatusApi =
        MockPISDetailsSuccessWithRejectedStatusApi();
    mockPISDetailsSuccessWithCompletedStatusApi =
        MockPISDetailsSuccessWithCompletedStatusApi();
    mockPisDetailsFailureApi = MockPISDetailsFailureApi();
    mockRectifyPisSuccessApi = MockRectifyPisSuccessApi();
    mockRectifyPisFailureApi = MockRectifyPisFailureApi();
    mockNavigatorObserver = MockNavigatorObserver();
    mockActions = MockPISDetailsActions();
  });

  testWidgets("Deposition-PIS - Initial Setup", (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsOneWidget);
    final backButton = find.byIcon(FOSIcons.back_icon);
    expect(backButton, findsOneWidget);
    await tester.tap(backButton);
    await tester.pumpAndSettle();
  });
  testWidgets("Deposition-PIS - Kabab Menu Click- Report error on receipt",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            showRectifyPage: true,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check kebab menu button widget is available
    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);

    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();

    // Click on Report error on receipt
    await tester.tap(find.text("Report error on receipt"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(onReportErrorScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });
  testWidgets("Deposition-PIS - Kabab Menu Click- Remove Reported Error",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            showRectifyPage: true,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check kebab menu button widget is available
    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);

    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();

    //Click on Remove Reported Error
    await tester.tap(find.text("Remove Reported Error"));
    await tester.pumpAndSettle();
    verify(
        () => mockNavigatorObserver.didPush(onRemoveErrReceiptScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });
  testWidgets("Deposition-PIS - Kabab Menu Click- View all Pay-in Slips",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            showRectifyPage: true,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check kebab menu button widget is available
    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);

    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();

    // Click on View all Pay-in Slips
    await tester.tap(find.text("View all Pay-in Slips"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(viewPayInSlipScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });
  testWidgets("Deposition-PIS - Kabab Menu Click- Cancel Pay-In Slips",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            showRectifyPage: true,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check kebab menu button widget is available
    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);

    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();

    // Click on Cancel all Pay-in Slips
    await tester.tap(find.text("Cancel Pay-In Slips"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(onCancelPisScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });
  testWidgets("Deposition-PIS - Kabab Menu Click- Helpdesk",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            showRectifyPage: true,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    // Check kebab menu button widget is available
    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);

    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();

    // Click on Helpdesk
    await tester.tap(find.text("Helpdesk"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });

  testWidgets("Deposition-PIS - Success with created status",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(SingleChildScrollView, skipOffstage: false),
        findsOneWidget);
    expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
    expect(find.byType(ListView, skipOffstage: false), findsOneWidget);
    expect(
        find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);

    final filledButtonWidgetKey = find.byType(FilledButtonWidget);
    expect(filledButtonWidgetKey, findsOneWidget);
    await tester.tap(filledButtonWidgetKey);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(any(), any()));
  });

  testWidgets("Deposition-PIS - Success with created status with Rejected PIS",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
            isRejectedPIS: true,
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(SingleChildScrollView, skipOffstage: false),
        findsOneWidget);
    expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
    expect(find.byType(ListView, skipOffstage: false), findsOneWidget);
    expect(
        find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);

    final filledButtonWidgetKey = find.byType(FilledButtonWidget);
    expect(filledButtonWidgetKey, findsOneWidget);
    await tester.tap(filledButtonWidgetKey);
    await tester.pumpAndSettle();
    find.byType(CustomDialogBoxWidget);
    final confirmButton = find.text("Rectify Now");
    await tester.tap(confirmButton, warnIfMissed: false);

    verify(() => mockNavigatorObserver.didPop(any(), any()));
  });

  testWidgets("Deposition-PIS - Success with pending status",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsPendingSuccessApi);
    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);
    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                  pisDetailsRequestModel:
                      PISDetailsRequestModel(payInSlipNo: "3456")),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
          )),
    );

    await tester.pumpWidget(widget);

    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    // expect(find.byType(SingleChildScrollView, skipOffstage: false),
    //     findsOneWidget);
    // expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
    // expect(find.byType(ListView, skipOffstage: false), findsWidgets);
    // expect(depositionBloc.pisDetailsEntity?.status?.toLowerCase(),
    //     ViewPayInSlipType.pending.name.toLowerCase());

    // expect(find.byType(Image, skipOffstage: false), findsAtLeastNWidgets(1));
    // expect(
    //     find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);
    // expect(find.byType(FilledButtonWidget), findsNothing);
  });

  testWidgets("Deposition-PIS - Success with completed status",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPISDetailsSuccessWithCompletedStatusApi);
    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);
    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                  pisDetailsRequestModel:
                      PISDetailsRequestModel(payInSlipNo: "3456")),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
          )),
    );

    await tester.pumpWidget(widget);

    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(SingleChildScrollView, skipOffstage: false),
        findsOneWidget);
    expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
    expect(find.byType(ListView, skipOffstage: false), findsWidgets);
    expect(depositionBloc.pisDetailsEntity?.status?.toLowerCase(),
        ViewPayInSlipType.completed.name.toLowerCase());

    expect(find.byType(Image, skipOffstage: false), findsAtLeastNWidgets(1));
    expect(
        find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);
    expect(find.byType(FilledButtonWidget), findsNothing);
  });

  testWidgets("Deposition-PIS - Success with rejected status",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPISDetailsSuccessWithRejectedStatusApi);
    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);
    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                  pisDetailsRequestModel:
                      PISDetailsRequestModel(payInSlipNo: "3456")),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
            isRejectedPIS: true,
            showRectifyPage: true,
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();

    expect(find.byType(SingleChildScrollView, skipOffstage: false),
        findsOneWidget);
    expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
    expect(find.byType(ListView, skipOffstage: false), findsWidgets);
    expect(depositionBloc.pisDetailsEntity?.status?.toLowerCase(),
        ViewPayInSlipType.rejected.name.toLowerCase());

    expect(find.byType(Image, skipOffstage: false), findsAtLeastNWidgets(1));
    expect(
        find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);
    // expect(find.byType(FilledButtonWidget), findsOneWidget);
    // await tester.tap(find.byType(FilledButtonWidget));
    // await tester.pumpAndSettle();
  });

  testWidgets("Deposition-PIS - Failure", (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsFailureApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisFailureApi);
    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(Duration(milliseconds: 400));
    expect(find.text("Technical error occurred"), findsOneWidget);
  });

  testWidgets("Deposition-PIS - Success with No Data Found",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            isFromNotification: true,
            actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsOneWidget);
    final backButton = find.byIcon(FOSIcons.back_icon);
    expect(backButton, findsOneWidget);
    await tester.tap(backButton);
    await tester.pumpAndSettle();
  });

  testWidgets("Deposition-PIS - Initial Setup with few events",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            // actions: mockActions,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(AppBarFullScreenWidget), findsOneWidget);

    depositionBloc.add(ShowRejectedPISDetailsEvent(PISDetailsEntity()));
    // depositionBloc.add(OnRectifyClickEvent(PISDetailsEntity()));
  });

  testWidgets("Deposition-PIS - success on recify click event",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisSuccessApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    // actions: mockActions,
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
            isFromNotification: true,
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    depositionBloc.add(OnRectifyClickEvent(PISDetailsEntity()));
  });

  testWidgets("Deposition-PIS - fail on recify click event",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsCreatedSuccessApi);

    rectifyPisRepository = RectifyPisRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        rectifyPisApi: mockRectifyPisFailureApi);

    final PISDetailsBloc depositionBloc = PISDetailsBloc(
        pisDetailsRepo: pisDetailsRepository,
        rectifyPisRepo: rectifyPisRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PISDetailsBloc>(
          create: (_) => depositionBloc
            ..add(
              GetPISDetailsEvent(
                pisDetailsRequestModel:
                    // actions: mockActions,
                    PISDetailsRequestModel(payInSlipNo: "3456"),
              ),
            ),
          child: PISDetailsScreen(
            viewPayInSlipEntity: viewPayInSlipDataEntity,
            actions: mockActions,
            isFromNotification: true,
          )),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    depositionBloc.add(OnRectifyClickEvent(PISDetailsEntity()));
  });
}
