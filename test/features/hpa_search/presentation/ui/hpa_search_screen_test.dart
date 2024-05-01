import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "package:fos_collection/features/hpa_search/presentation/ui/hpa_search_screen.dart";
import "package:mocktail/mocktail.dart" as mocktail;
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart";
import "package:visibility_detector/visibility_detector.dart";

import "../../../common/testable_widget_wrapper.dart";

class HpaSearchBlocMock extends bloc_test
    .MockBloc<HpaSearchEvent, HpaSearchDataState> implements HpaSearchBloc {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // NEW

  Widget makeTestableWidget(
      {required Widget child, required HpaSearchBloc bloc}) {
    return BlocProvider<HpaSearchBloc>(
      create: (context) => bloc,
      child: TestableWidgetWrapper(childWidget: child),
    );
  }

  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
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
    final bloc = HpaSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(
          HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.initial));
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

  testWidgets("renders HpaSearchDataState State Loading",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final bloc = HpaSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HpaSearchDataState(
            hpaSearchStatus: HpaSearchStatus.loading,
            noRecordFound: false,
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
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
    final bloc = HpaSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HpaSearchDataState(
            hpaSearchStatus: HpaSearchStatus.loaded,
            noRecordFound: true,
          ));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
    expect(find.byKey(const Key("k_NoRecordFound")), findsOneWidget);
  });

  testWidgets(
      "renders HpaSearchDataState State with Allocated Account Record Found",
      (WidgetTester tester) async {
    final page = HpaSearchScreen();
    final bloc = HpaSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HpaSearchDataState(
          hpaSearchStatus: HpaSearchStatus.loaded,
          noRecordFound: false,
          allocatedAccountEntity: getHpaSearchentity()));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
  });
}
