import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/disposition/history/data/repository_impl/disposition_history_repository_impl.dart";
import "package:fos_collection/features/disposition/history/presentation/bloc/disposition_history_bloc.dart";
import "package:fos_collection/features/disposition/history/presentation/ui/disposition_history_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_disposition_history_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockDispositionHistoryActions mockDispositionHistoryActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockDispositionHistoryActions = MockDispositionHistoryActions();
  });

  testWidgets("Ptp Mom History Intial State", (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc,
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Ptp Mom Initail state Event With Hpa Number",
      (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc..add(IntialDataEvent(hpaNumber: "5382242")),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.listRecord), findsOneWidget);
  });

  testWidgets("Ptp Mom Initail state Without Hpa Number",
      (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc..add(IntialDataEvent()),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
  });

  testWidgets("Ptp Mom History Without Search", (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) =>
            accountsBloc..add(DispositionHistoryApiEvent(hpaNumber: "5382242")),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.listRecord), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Ptp Mom History With Search", (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc
          ..add(
              DispositionHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.listRecord), findsOneWidget);
  });

  testWidgets("Ptp Mom History With Search Failure, No Internet",
      (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoNotConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc
          ..add(
              DispositionHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
  });

  testWidgets("Ptp Mom History With Api Failure", (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApiFailure());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc
          ..add(
              DispositionHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.failureSnakbar),
        findsOneWidget);
    await tester.pumpWidget(widget);
  });

  testWidgets("Ptp Mom History With Search Failure, Empty List",
      (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApiEmptyList());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc
          ..add(
              DispositionHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
  });

  testWidgets("Ptp Mom History With Search, On Tap Filter PTP History",
      (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc
          ..add(
              DispositionHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.listRecord), findsOneWidget);
    accountsBloc.add(OnTapDispositionHistoryChipFilterTypeEvent(
        dispositionHistoryFilterType: DispositionHistoryFilterType.ptpHistory));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.listRecord), findsOneWidget);
  });

  testWidgets("Ptp Mom History With Search, On Tap Filter All Mom",
      (WidgetTester tester) async {
    final DispositionHistoryRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            ptpMomHistoryApi: MockDispositionHistoryApi());

    final DispositionHistoryBloc accountsBloc =
        DispositionHistoryBloc(ptpMomHistoryRepo: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryBloc>(
        create: (_) => accountsBloc
          ..add(
              DispositionHistoryApiEvent(hpaNumber: "5382242", isSearch: true)),
        child: DispositionHistoryScreen(
            dispositionHistoryActions: mockDispositionHistoryActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(
        find.byKey(DispositionHistoryWidgetKeys.searchWidget), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.chipList), findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.listRecord), findsOneWidget);
    accountsBloc.add(OnTapDispositionHistoryChipFilterTypeEvent(
        dispositionHistoryFilterType: DispositionHistoryFilterType.allMom));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryWidgetKeys.listRecord), findsOneWidget);
  });
}
