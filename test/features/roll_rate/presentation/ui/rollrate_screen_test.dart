import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/roll_rate/data/datasource/remote/roll_rate_api.dart";
import "package:fos_collection/features/roll_rate/data/repository_impl/roll_rate_repository_impl.dart";
import "package:fos_collection/features/roll_rate/presentation/bloc/roll_rate_bloc.dart";
import "package:fos_collection/features/roll_rate/presentation/bloc/roll_rate_event.dart";
import "package:fos_collection/features/roll_rate/presentation/ui/roll_rate_screen.dart";
import "package:mocktail/mocktail.dart";
import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_rollrate_remote_data_source.dart";

class MockRollRateApi extends Mock implements RollRateApi {}

void main() {
  late RollRateRepositoryImpl rollRateRepositoryImpl;
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("RollRate Screen with Data", (WidgetTester tester) async {
    final MockRollRateSuccessApi mockRollRateApi = MockRollRateSuccessApi();
    rollRateRepositoryImpl = RollRateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      rollRateApi: mockRollRateApi,
    );
    final RollRateScreenBloc depositionBloc =
        RollRateScreenBloc(roleRateRepository: rollRateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RollRateScreenBloc>(
        create: (_) => depositionBloc..add(RollRateInitialEvent()),
        child: RollRateScreenView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //UnBatchedDepositionScreen
    expect(find.byType(RollRateScreenView), findsWidgets);
    expect(find.byType(ApplicationChipWidget<dynamic>), findsWidgets);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(FOSIcons.kebab_menu));
    await tester.pumpAndSettle();
    // Click on Helpdesk
    final helpDeskMenu = find.text("Raise a Ticket").last;
    await tester.tap(helpDeskMenu);
  });

  testWidgets("RollRate select chip filter selected",
      (WidgetTester tester) async {
    final MockRollRateSuccessApi mockRollRateApi = MockRollRateSuccessApi();
    rollRateRepositoryImpl = RollRateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      rollRateApi: mockRollRateApi,
    );
    final RollRateScreenBloc depositionBloc =
        RollRateScreenBloc(roleRateRepository: rollRateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RollRateScreenBloc>(
        create: (_) => depositionBloc..add(RollRateInitialEvent()),
        child: RollRateScreenView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ApplicationChipWidget<dynamic>), findsOneWidget);
    final chip = find.byType(ChoiceChip, skipOffstage: false);
    expect(chip, findsWidgets);

    await tester.tap(chip.first);
    await tester.pumpAndSettle();
  });

  testWidgets("RollRate Screen In api failure", (WidgetTester tester) async {
    final MockRollRateFailureApi mockRollRateFailureApi =
        MockRollRateFailureApi();
    rollRateRepositoryImpl = RollRateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      rollRateApi: mockRollRateFailureApi,
    );
    final RollRateScreenBloc depositionBloc =
        RollRateScreenBloc(roleRateRepository: rollRateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<RollRateScreenBloc>(
        create: (_) => depositionBloc..add(RollRateInitialEvent()),
        child: RollRateScreenView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.text("Technical error occurred"), findsWidgets);
  });
}
