import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/data/repository_impl/ptp_mom_history_repository_impl.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/presentation/bloc/ptp_mom_history_bloc.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/presentation/ui/ptp_mom_history_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_ptp_mom_history_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockPtpMomHistoryActions mockPtpMomHistoryActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockPtpMomHistoryActions = MockPtpMomHistoryActions();
  });

  testWidgets("Ptp Mom History Intial State", (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc,
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Ptp Mom Initail state Event With Hpa Number",
      (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc..add(IntialDataEvent(hpaNumber: "5382242")),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.listRecord), findsOneWidget);
  });

  testWidgets("Ptp Mom Initail state Without Hpa Number",
      (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc..add(IntialDataEvent()),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
  });

  testWidgets("Ptp Mom History Without Search", (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) =>
            accountsBloc..add(PtpMomHistoryApiEvent(hpaNumber: "5382242")),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.listRecord), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Ptp Mom History With Search", (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc
          ..add(PtpMomHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.listRecord), findsOneWidget);
  });

  testWidgets("Ptp Mom History With Search Failure, No Internet",
      (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoNotConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc
          ..add(PtpMomHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
  });

  testWidgets("Ptp Mom History With Api Failure", (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApiFailure());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc
          ..add(PtpMomHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.failureSnakbar), findsOneWidget);
    await tester.pumpWidget(widget);
  });

  testWidgets("Ptp Mom History With Search Failure, Empty List",
      (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApiEmptyList());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc
          ..add(PtpMomHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
  });

  testWidgets("Ptp Mom History With Search, On Tap Filter PTP History",
      (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc
          ..add(PtpMomHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.listRecord), findsOneWidget);
    accountsBloc.add(OnTapPtpMomChipFilterTypeEvent(
        ptpMomHistoryFilterType: PtpMomHistoryFilterType.ptpHistory));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.listRecord), findsOneWidget);
  });

  testWidgets("Ptp Mom History With Search, On Tap Filter All Mom",
      (WidgetTester tester) async {
    final PtpMomHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        PtpMomHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockPtpMomHistoryApi());

    final PtpMomHistoryBloc accountsBloc =
        PtpMomHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PtpMomHistoryBloc>(
        create: (_) => accountsBloc
          ..add(PtpMomHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child:
            PtpMomHistoryScreen(ptpMomHistoryActions: mockPtpMomHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.listRecord), findsOneWidget);
    accountsBloc.add(OnTapPtpMomChipFilterTypeEvent(
        ptpMomHistoryFilterType: PtpMomHistoryFilterType.allMom));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PtpMomHistoryWidgetKeys.listRecord), findsOneWidget);
  });
}
