import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/fe_tracking/data/repository_impl/fe_tracking_repository_impl.dart";
import "package:fos_collection/features/fe_tracking/presentation/bloc/fe_tracking_bloc.dart";
import "package:fos_collection/features/fe_tracking/presentation/bloc/fe_tracking_event.dart";
import "package:fos_collection/features/fe_tracking/presentation/bloc/fe_tracking_state.dart";
import "package:fos_collection/features/fe_tracking/presentation/ui/components/fe_tracking_bottom_sheet.dart";
import "package:fos_collection/features/fe_tracking/presentation/ui/fe_tracking_screen.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:mocktail/mocktail.dart";
import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_fe_tracking_data_source.dart";

void main() {
  late FETrackingRepositoryImpl feTrackingRepositoryImpl;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("Load FE Tracking Screen", (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingSuccessApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(GoogleMap), findsOneWidget);
    await tester.tap(find.byType(GoogleMap).first);
  });

  testWidgets("Load FE Tracking Screen - Empty Data",
      (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingSuccessApiWithEmptyData(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Load FE Tracking Screen - Error ", (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingFailureApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byIcon(FOSIcons.kebab_menu));
    await tester.pumpAndSettle();
    // Click on Helpdesk
    final helpDeskMenu = find.text("Helpdesk").last;
    await tester.tap(helpDeskMenu);
  });

  testWidgets("Load FE Tracking Screen - kebab menu helpdesk",
      (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfoWithNoInternet(),
      feTrackingApi: MockFETrackingFailureApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(" FE Tracking Screen - bottomsheet", (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingSuccessApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    feTrackingBloc.add(OnFETrackingMarkerTapEvent(userId: "100005737"));
    await tester.pumpAndSettle();

    expect(find.byType(FETrackingBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(RawMaterialButton));
  });

  testWidgets(" FE Tracking Screen - bottomsheet", (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingSuccessApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 40000));

    await tester.tap(find.byType(IconButton).first);
  });

  testWidgets("FE Tracking Screen - Loading screen",
      (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingSuccessApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 40000));

    feTrackingBloc.emit(
        FETrackingState(status: FETrackingStatus.loading, key: ValueKey(1)));

    await tester.pump();
    await tester.pumpAndSettle();
  });

  testWidgets("Load FE Tracking bottomsheet swipe event trigger",
      (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingSuccessApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
      feTrackingRepository: feTrackingRepositoryImpl,
      locationHelper: MockLocationHelper(),
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<FETrackingBloc>(
        create: (_) => feTrackingBloc,
        child: FETrackingView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(GoogleMap), findsOneWidget);
    await tester.tap(find.byType(GoogleMap).first);

    feTrackingBloc.add(OnFETrackingBottomSheetSwipeEvent(isSwipeUp: true));
    feTrackingBloc.add(OnFETrackingAddMarkerOnMapEvent());
    await tester.pump();
  });
}
