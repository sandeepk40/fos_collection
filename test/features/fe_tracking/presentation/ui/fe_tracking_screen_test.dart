import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/fe_tracking/data/repository_impl/fe_tracking_repository_impl.dart";
import "package:fos_collection/features/fe_tracking/presentation/bloc/fe_tracking_bloc.dart";
import "package:fos_collection/features/fe_tracking/presentation/ui/components/fe_circular_marker_text_widget.dart";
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
        userInfoRepository: MockUserInfoRepositoryWithReportees());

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
  });

  testWidgets("Load FE Tracking Screen - Empty Data ",
      (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivity(),
      feTrackingApi: MockFETrackingSuccessApiWithEmptyData(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
        feTrackingRepository: feTrackingRepositoryImpl,
        locationHelper: MockLocationHelper(),
        userInfoRepository: MockUserInfoRepositoryWithReportees());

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
        userInfoRepository: MockUserInfoRepositoryWithReportees());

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

  testWidgets("Load FE Tracking Screen - internet not available",
      (WidgetTester tester) async {
    feTrackingRepositoryImpl = FETrackingRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfoWithNoInternet(),
      feTrackingApi: MockFETrackingFailureApi(),
    );
    final FETrackingBloc feTrackingBloc = FETrackingBloc(
        feTrackingRepository: feTrackingRepositoryImpl,
        locationHelper: MockLocationHelper(),
        userInfoRepository: MockUserInfoRepositoryWithReportees());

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
}
