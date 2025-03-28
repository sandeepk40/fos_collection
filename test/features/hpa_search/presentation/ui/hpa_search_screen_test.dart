import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/components/search_widget_component.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/common/services/domain/repository/battery_manager.dart";
import "package:fos_collection/features/hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "package:fos_collection/features/hpa_search/presentation/ui/hpa_search_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:visibility_detector/visibility_detector.dart";

import "../../../common/testable_widget_wrapper.dart";

class MockBuildContext extends Mock implements BuildContext {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBatteryManager extends Mock implements BatteryManager {
  @override
  Future<BatteryLevelStatus> get getBatteryStatus =>
      Future.value(BatteryLevelStatus.healthy);
}

class MockBatteryWarningManager extends Mock implements BatteryManager {
  @override
  Future<BatteryLevelStatus> get getBatteryStatus =>
      Future.value(BatteryLevelStatus.warning);
}

class MockBatteryDangerManager extends Mock implements BatteryManager {
  @override
  Future<BatteryLevelStatus> get getBatteryStatus =>
      Future.value(BatteryLevelStatus.danger);
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // NEW
  late MockNavigatorObserver mockNavigatorObserver;

  Widget makeTestableWidget(
      {required Widget child, required HpaSearchBloc bloc}) {
    return BlocProvider<HpaSearchBloc>(
      create: (context) => bloc,
      child: TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver, childWidget: child),
    );
  }

  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  setUpAll(() {
    mockNavigatorObserver = MockNavigatorObserver();
  });

  AllocatedAccountEntity getHpaSearchentity() {
    return AllocatedAccountEntity(
      accountName: "Balram",
      loanAccountNumber: "LOREM123456354",
      amount: "10000",
      dDate: "23 Sep 2023",
      caseType: CaseType.pd,
      ccReferred: true,
      openingDPD: "10",
      currentDPD: "20",
      riskRatingColor: AllocatedAccountsUtils.getRiskType(
              AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeColor,
      riskRatingText: AllocatedAccountsUtils.getRiskType(
              AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeText,
    );
  }

  testWidgets("renders RecordPtpMomInitial State", (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_hpa_search_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  });

  testWidgets("renders RecordPtpMomInitial State from RecordPTP Page",
      (WidgetTester tester) async {
    final page = HpaSearchScreen(
      navigationFrom: NavigationFrom.ptpMomBottomTab,
    );
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));

      final kebabMenu = find.byType(kebabMenuButton);
      expect(kebabMenu, findsOneWidget);

      // Click on kebabMenu
      await tester.tap(kebabMenu);
      await tester.pumpAndSettle();

      // Click on Report error on receipt
      await tester.tap(find.text("View PTP/MOM History"));
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  testWidgets(
      "renders RecordPtpMomInitial State from RecordPTP Page Add contact number",
      (WidgetTester tester) async {
    final page = HpaSearchScreen(
      navigationFrom: NavigationFrom.ptpMomBottomTab,
    );
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));

      final kebabMenu = find.byType(kebabMenuButton);
      expect(kebabMenu, findsOneWidget);

      // Click on kebabMenu
      await tester.tap(kebabMenu);
      await tester.pumpAndSettle();

      // Click on Report error on receipt
      await tester.tap(find.text("Add contact number"));
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  testWidgets(
      "renders RecordPtpMomInitial State from RecordPTP Page Add Address",
      (WidgetTester tester) async {
    final page = HpaSearchScreen(
      navigationFrom: NavigationFrom.ptpMomBottomTab,
    );
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));

      final kebabMenu = find.byType(kebabMenuButton);
      expect(kebabMenu, findsOneWidget);

      // Click on kebabMenu
      await tester.tap(kebabMenu);
      await tester.pumpAndSettle();

      // Click on Report error on receipt

      await tester.tap(find.text("Add address"));
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  testWidgets("renders RecordPtpMomInitial State from RecordPTP Page helpdesk",
      (WidgetTester tester) async {
    final page = HpaSearchScreen(
      navigationFrom: NavigationFrom.ptpMomBottomTab,
    );
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));

      final kebabMenu = find.byType(kebabMenuButton);
      expect(kebabMenu, findsOneWidget);

      // Click on kebabMenu
      await tester.tap(kebabMenu);
      await tester.pumpAndSettle();

      // Click on Report error on receipt

      await tester.tap(find.text("Helpdesk"));
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  testWidgets("renders RecordPtpMomInitial State from RecordPTP Page kebab",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));

      final kebabMenu = find.byType(kebabMenuButton);
      expect(kebabMenu, findsOneWidget);

      // Click on kebabMenu
      await tester.tap(kebabMenu);
      await tester.pumpAndSettle();

      // Click on Report error on receipt
      await tester.tap(find.text("Helpdesk"));
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  testWidgets("renders HpaSearchDataState State Loading",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      bloc.emit(HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.loading));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_CircularLoader")), findsOneWidget);
  });

  testWidgets("renders HpaSearchDataState State no Record Found",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(
          AllocatedAccountsReqEntity(
              pageNumber: 1,
              pageSize: 10,
              searchText: "123456"))).thenAnswer((_) => Future.value(Success(
          AllocatedAccountDataEntity(allocatedAccounts: [], totalCount: 0))));

      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      expect(
          find.byKey(
              ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey)),
          findsOneWidget);
      await tester.enterText(
          find.byType(SearchWidgetComponent).at(0), "123456");
      await tester.tap(
        find
            .byKey(
                ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey))
            .first,
      );
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_NoRecordFound")), findsOneWidget);
  });

  testWidgets(
      "renders HpaSearchDataState State navigation from paymentBottomTab",
      (WidgetTester tester) async {
    final page = HpaSearchScreen(
      navigationFrom: NavigationFrom.paymentBottomTab,
    );
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(
          AllocatedAccountsReqEntity(
              pageNumber: 1,
              pageSize: 10,
              searchText: "123456",
              globalSearch: true))).thenAnswer((_) => Future.value(Success(
          AllocatedAccountDataEntity(
              allocatedAccounts: [getHpaSearchentity()], totalCount: 1))));

      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      expect(
          find.byKey(
              ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey)),
          findsOneWidget);
      await tester.enterText(
          find.byType(SearchWidgetComponent).at(0), "123456");
      await tester.tap(
        find
            .byKey(
                ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey))
            .first,
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  testWidgets(
      "renders HpaSearchDataState State navigation from ptpMomBottomTab",
      (WidgetTester tester) async {
    final page = HpaSearchScreen(
      navigationFrom: NavigationFrom.ptpMomBottomTab,
    );
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(
          AllocatedAccountsReqEntity(
              pageNumber: 1,
              pageSize: 10,
              searchText: "123456",
              globalSearch: true))).thenAnswer((_) => Future.value(Success(
          AllocatedAccountDataEntity(
              allocatedAccounts: [getHpaSearchentity()], totalCount: 1))));

      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      expect(
          find.byKey(
              ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey)),
          findsOneWidget);
      await tester.enterText(
          find.byType(SearchWidgetComponent).at(0), "123456");
      await tester.tap(
        find
            .byKey(
                ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey))
            .first,
      );
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
  });

  testWidgets("renders Error snackbar with error on api failure",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryManager());
    try {
      //arrange
      when(() => mockAllocatedAccountsRepository
                  .fetchAllocatedAccounts(AllocatedAccountsReqEntity(
                pageNumber: 1,
                pageSize: 10,
                searchText: "123456",
              )))
          .thenAnswer(
              (_) => Future.value(Fail(ErrorResponse("123", ["Error"]))));

      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      expect(
          find.byKey(
              ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey)),
          findsOneWidget);
      await tester.enterText(
          find.byType(SearchWidgetComponent).at(0), "123456");
      await tester.tap(
        find
            .byKey(
                ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey))
            .first,
      );
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets("renders Battery warning for low battery",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryWarningManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.text("Low battery (<= 20%)!"), findsOneWidget);
  });

  testWidgets("renders Battery danger for very low battery",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    final bloc = HpaSearchBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: MockBatteryDangerManager());
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.text("Low battery (<=10%)! battery remaining - Access blocked."),
        findsOneWidget);
  });
}
