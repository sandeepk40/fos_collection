import "package:database/master/master_database_connector.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/utils/user_session_info.dart";
import "package:fos_collection/features/collection_dashboard/domain/mapper/mapper_performance_metric_entity.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/performance/data/datasource/remote/performance_details_api.dart";
import "package:fos_collection/features/performance/data/repository_imp/performance_details_repository_impl.dart";
import "package:fos_collection/features/performance/presentation/bloc/performance_details_bloc.dart";
import "package:fos_collection/features/performance/presentation/bloc/performance_details_event.dart";
import "package:fos_collection/features/performance/presentation/ui/performance_details_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../../mock_data/mock_performance_details_remote_data_source.dart";

class MockPerformanceDetailsApi extends Mock implements PerformanceDetailsApi {}

class MockAMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {}

void main() {
  late PerformanceDetailsRepositoryImpl performanceDetailsRepositoryImpl;
  late MapperPerformanceMetricEntity performanceMetricEntity;
  late MockNavigatorObserver mockNavigatorObserver;
  late UserSessionInfo userSessionInfo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
    performanceMetricEntity = MapperPerformanceMetricEntity();
    userSessionInfo = UserSessionInfo();
    userSessionInfo.userInfoEntity = UserInfoEntity(
        empCode: "24004088",
        name: "Amit",
        designationCode: "L4DH",
        branchCode: "HO",
        emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
        mobileNo: "9678006780",
        userRole: UserRole.businessAndCollections,
        userType: UserType.blm,
        userAccessType: UserAccessType.fieldExecutive,
        reporteesList: [reportee]);
  });

  testWidgets("Load performance data based on user types",
      (WidgetTester tester) async {
    MockPerformanceDetailsSuccessApi mockPerformanceDetailsSuccessApi =
        MockPerformanceDetailsSuccessApi();
    MockUserInfo mockUserInfo = MockUserInfo();

    performanceDetailsRepositoryImpl = PerformanceDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        performanceDetailsApi: mockPerformanceDetailsSuccessApi,
        performanceMetricEntity: performanceMetricEntity);

    final PerformanceDetailsScreenBloc performanceDetailsScreenBloc =
        PerformanceDetailsScreenBloc(
            performanceDetailsRepository: performanceDetailsRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PerformanceDetailsScreenBloc>(
        create: (_) =>
            performanceDetailsScreenBloc..add(PerformanceDetailsInitialEvent()),
        child: PerformanceDetailsScreenView(
          performanceMetricList: [],
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(PerformanceDetailsScreenView), findsWidgets);
  });

  testWidgets("performance details screen api failure",
      (WidgetTester tester) async {
    MockPerformanceDetailsFailureApi mockPerformanceDetailsFailureApi =
        MockPerformanceDetailsFailureApi();
    MockUserInfo mockUserInfo = MockUserInfo();

    performanceDetailsRepositoryImpl = PerformanceDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        performanceDetailsApi: mockPerformanceDetailsFailureApi,
        performanceMetricEntity: performanceMetricEntity);

    final PerformanceDetailsScreenBloc performanceDetailsScreenBloc =
        PerformanceDetailsScreenBloc(
            performanceDetailsRepository: performanceDetailsRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PerformanceDetailsScreenBloc>(
        create: (_) =>
            performanceDetailsScreenBloc..add(PerformanceDetailsInitialEvent()),
        child: PerformanceDetailsScreenView(
          performanceMetricList: [],
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(PerformanceDetailsScreenView), findsWidgets);
  });

  testWidgets("On app bar back arrow tapped", (WidgetTester tester) async {
    MockPerformanceDetailsSuccessApi mockPerformanceDetailsSuccessApi =
        MockPerformanceDetailsSuccessApi();
    MockUserInfo mockUserInfo = MockUserInfo();

    performanceDetailsRepositoryImpl = PerformanceDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        performanceDetailsApi: mockPerformanceDetailsSuccessApi,
        performanceMetricEntity: performanceMetricEntity);

    final PerformanceDetailsScreenBloc performanceDetailsScreenBloc =
        PerformanceDetailsScreenBloc(
      performanceDetailsRepository: performanceDetailsRepositoryImpl,
    );
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<PerformanceDetailsScreenBloc>(
        create: (_) =>
            performanceDetailsScreenBloc..add(PerformanceDetailsInitialEvent()),
        child: PerformanceDetailsScreenView(
          performanceMetricList: [],
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    final backNavKey =
        find.byKey(PerformanceDetailsWidgetKeys.performanceBackKey);
    //Tap on Back Button
    await tester.tap(backNavKey);
    await tester.pumpAndSettle();
    //Look for back nav Key
    expect(backNavKey, findsNothing);
  });
}
