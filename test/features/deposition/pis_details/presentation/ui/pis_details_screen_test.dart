import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/common/components/deposition_card_widget.dart";
import "package:fos_collection/features/deposition/pis_details/data/datasource/remote/pis_details_api.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_request_model.dart";
import "package:fos_collection/features/deposition/pis_details/data/repository_imp/pis_details_repository_impl.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/bloc/pis_details_bloc.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/ui/pis_details_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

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
}

void main() {
  late PISDetailsRepositoryImpl pisDetailsRepository;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockPISDetailsSuccessApi mockPisDetailsSuccessApi;
  late MockPISDetailsFailureApi mockPisDetailsFailureApi;
  late MockPISDetailsSuccessWithPendingStatusApi
      mockPISDetailsSuccessWithPendingStatusApi;
  late MockPISDetailsSuccessWithCompletedStatusApi
      mockPISDetailsSuccessWithCompletedStatusApi;
  late MockPISDetailsSuccessWithRejectedStatusApi
      mockPISDetailsSuccessWithRejectedStatusApi;
  late MockNavigatorObserver navigatorObserver;
  late MockPISDetailsActions mockActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockPisDetailsSuccessApi = MockPISDetailsSuccessApi();
    mockPisDetailsFailureApi = MockPISDetailsFailureApi();
    mockPISDetailsSuccessWithPendingStatusApi =
        MockPISDetailsSuccessWithPendingStatusApi();
    mockPISDetailsSuccessWithCompletedStatusApi =
        MockPISDetailsSuccessWithCompletedStatusApi();
    mockPISDetailsSuccessWithRejectedStatusApi =
        MockPISDetailsSuccessWithRejectedStatusApi();
    navigatorObserver = MockNavigatorObserver();
    mockActions = MockPISDetailsActions();
  });

  testWidgets("Deposition-PIS - Initial Setup", (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsSuccessApi);
    final PISDetailsBloc depositionBloc = PISDetailsBloc(pisDetailsRepository);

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
            isRejectedPIS: false,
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
  testWidgets("Deposition-PIS - Success with created status",
      (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsSuccessApi);
    final PISDetailsBloc depositionBloc = PISDetailsBloc(pisDetailsRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: navigatorObserver,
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
            isRejectedPIS: false,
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
    verify(() => navigatorObserver.didPush(any(), any()));
  });

  // testWidgets("Deposition-PIS - Success with pending status",
  //     (WidgetTester tester) async {
  //   pisDetailsRepository = PISDetailsRepositoryImpl(
  //       networkInfo: mockNetworkConnectivityInfo,
  //       pisDetailsApi: mockPISDetailsSuccessWithPendingStatusApi);
  //   final PISDetailsBloc depositionBloc = PISDetailsBloc(pisDetailsRepository);
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<PISDetailsBloc>(
  //         create: (_) => depositionBloc
  //           ..add(
  //             GetPISDetailsEvent(
  //                 pisDetailsRequestModel:
  //                     PISDetailsRequestModel(payInSlipNo: "3456")),
  //           ),
  //         child: PISDetailsScreen(
  //           viewPayInSlipEntity: viewPayInSlipDataEntity,
  //           actions: mockActions,
  //           isRejectedPIS: false,
  //         )),
  //   );
  //
  //   await tester.pumpWidget(widget);
  //
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle();
  //   expect(find.byType(SingleChildScrollView, skipOffstage: false),
  //       findsOneWidget);
  //   expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
  //   expect(find.byType(ListView, skipOffstage: false), findsOneWidget);
  //   expect(depositionBloc.pisDetailsEntity?.status?.toLowerCase(),
  //       ViewPayInSlipType.pending.name.toLowerCase());
  //
  //   expect(find.byType(Image, skipOffstage: false), findsOneWidget);
  //   expect(
  //       find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);
  //   expect(find.byType(FilledButtonWidget), findsNothing);
  // });

    await tester.pumpWidget(widget);

    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(SingleChildScrollView, skipOffstage: false),
        findsOneWidget);
    expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
    expect(find.byType(ListView, skipOffstage: false), findsOneWidget);
    expect(depositionBloc.pisDetailsEntity?.status?.toLowerCase(),
        ViewPayInSlipType.pending.name.toLowerCase());
    //TODO: commented because if it is place of deposit is  branch then image will not be there
    // expect(find.byType(Image, skipOffstage: false), findsOneWidget);
    expect(
        find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);
    expect(find.byType(FilledButtonWidget), findsNothing);
  });
  // testWidgets("Deposition-PIS - Success with completed status",
  //     (WidgetTester tester) async {
  //   pisDetailsRepository = PISDetailsRepositoryImpl(
  //       networkInfo: mockNetworkConnectivityInfo,
  //       pisDetailsApi: mockPISDetailsSuccessWithCompletedStatusApi);
  //   final PISDetailsBloc depositionBloc = PISDetailsBloc(pisDetailsRepository);
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<PISDetailsBloc>(
  //         create: (_) => depositionBloc
  //           ..add(
  //             GetPISDetailsEvent(
  //                 pisDetailsRequestModel:
  //                     PISDetailsRequestModel(payInSlipNo: "3456")),
  //           ),
  //         child: PISDetailsScreen(
  //           viewPayInSlipEntity: viewPayInSlipDataEntity,
  //           actions: mockActions,
  //           isRejectedPIS: false,
  //         )),
  //   );
  //
  //   await tester.pumpWidget(widget);
  //
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle();
  //   expect(find.byType(SingleChildScrollView, skipOffstage: false),
  //       findsOneWidget);
  //   expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
  //   expect(find.byType(ListView, skipOffstage: false), findsOneWidget);
  //   expect(depositionBloc.pisDetailsEntity?.status?.toLowerCase(),
  //       ViewPayInSlipType.completed.name.toLowerCase());
  //
  //   expect(find.byType(Image, skipOffstage: false), findsOneWidget);
  //   expect(
  //       find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);
  //   expect(find.byType(FilledButtonWidget), findsNothing);
  // });
  //
  // testWidgets("Deposition-PIS - Success with rejected status",
  //     (WidgetTester tester) async {
  //   pisDetailsRepository = PISDetailsRepositoryImpl(
  //       networkInfo: mockNetworkConnectivityInfo,
  //       pisDetailsApi: mockPISDetailsSuccessWithRejectedStatusApi);
  //   final PISDetailsBloc depositionBloc = PISDetailsBloc(pisDetailsRepository);
  //
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<PISDetailsBloc>(
  //         create: (_) => depositionBloc
  //           ..add(
  //             GetPISDetailsEvent(
  //                 pisDetailsRequestModel:
  //                     PISDetailsRequestModel(payInSlipNo: "3456")),
  //           ),
  //         child: PISDetailsScreen(
  //           viewPayInSlipEntity: viewPayInSlipDataEntity,
  //           actions: mockActions,
  //           isRejectedPIS: false,
  //         )),
  //   );
  //
  //   await tester.pumpWidget(widget);
  //
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle();
  //   expect(find.byType(SingleChildScrollView, skipOffstage: false),
  //       findsOneWidget);
  //   expect(depositionBloc.pisDetailsEntity?.receiptDataEntity, isNotEmpty);
  //   expect(find.byType(ListView, skipOffstage: false), findsOneWidget);
  //   expect(depositionBloc.pisDetailsEntity?.status?.toLowerCase(),
  //       ViewPayInSlipType.rejected.name.toLowerCase());
  //
  //   expect(find.byType(Image, skipOffstage: false), findsOneWidget);
  //   expect(
  //       find.byType(DepositionCardWidget, skipOffstage: false), findsWidgets);
  //   expect(find.byType(FilledButtonWidget), findsNothing);
  // });

  testWidgets("Deposition-PIS - Failure", (WidgetTester tester) async {
    pisDetailsRepository = PISDetailsRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        pisDetailsApi: mockPisDetailsFailureApi);
    final PISDetailsBloc depositionBloc = PISDetailsBloc(pisDetailsRepository);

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
            isRejectedPIS: false,
          )),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(Duration(milliseconds: 400));
    expect(find.text("Technical error occurred"), findsOneWidget);
  });
}
