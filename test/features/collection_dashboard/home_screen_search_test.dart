import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/home/home_screen_bloc.dart";
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen_search.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:get_it/get_it.dart";
import "package:mocktail/mocktail.dart";
import "package:mocktail/mocktail.dart" as mocktail;

import "../common/testable_widget_wrapper.dart";
import "mock_data/mock_home_screen_search_data_source.dart";

class HomeScreenSearchBlocMock
    extends bloc_test.MockBloc<HomeScreenEvent, HomeScreenCompletedState>
    implements HomeScreenBloc {}

class MockBuildContext extends Mock implements BuildContext {}

void main() async {
  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()));
  await GetIt.instance.reset();
  GetIt.instance.registerFactory<CloudTelephonyBloc>(() => cloudTelephonyBloc);
  Widget makeTestableWidget({
    required Widget child,
    required HomeScreenBloc bloc,
    MockNavigatorObserver? navigatorObserver,
  }) {
    return BlocProvider<HomeScreenBloc>(
      create: (context) => bloc,
      child: TestableWidgetWrapper(
        mockObserver: navigatorObserver ?? MockNavigatorObserver(),
        childWidget: child,
      ),
    );
  }

  late MockBuildContext mockBuildContext;
  late MockHomeScreenSearchActions mockActions;

  setUp(() {
    mockBuildContext = MockBuildContext();
    mockActions = MockHomeScreenSearchActions();
  });

  testWidgets("renders HomeScreenSearch Initial State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch();
    final bloc = HomeScreenSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(
          HomeScreenCompletedState(status: HomeScreenStatus.initial));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
    expect(
        find.byKey(const Key("k_home_screen_search_initial")), findsOneWidget);
  });

  //TODO:- Bala Need to Fix it
  /*
  testWidgets("renders HomeScreenSearch AppBar OnClick State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch(
      actions: mockActions,
    );
    final bloc = HomeScreenSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(
          HomeScreenCompletedState(status: HomeScreenStatus.initial));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
    expect(
        find.byKey(const Key("k_home_screen_search_initial")), findsOneWidget);

    await tester.tap(find.byType(IconButton).first);
    await tester.pumpAndSettle();
  });*/

  testWidgets("renders HomeScreenSearch Loading State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch(
      actions: mockActions,
    );
    final bloc = HomeScreenSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
            searchText: "123456",
            status: HomeScreenStatus.searchLoading,
            listAccounts: [],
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
    expect(
        find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_loading_indicator")),
        findsOneWidget);
  });

  testWidgets("renders HomeScreenSearch NoData State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch(
      actions: mockActions,
    );
    final bloc = HomeScreenSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
            searchText: "123456",
            listAccounts: [],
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
    expect(
        find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
  });

  testWidgets("renders HomeScreenSearch Data State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch(
      actions: mockActions,
    );
    final bloc = HomeScreenSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
            searchText: "123456",
            isSearched: true,
            listAccounts: [
              AllocatedAccountEntity(
                  accountName: "Balram",
                  loanAccountNumber: "LOREM123456354",
                  amount: "10000",
                  dDate: "23 Sep 2023",
                  caseType: CaseType.PD,
                  ccReferred: true,
                  openingDPD: "10",
                  currentDPD: "20",
                  riskRatingColor: CommonUtils.getRiskType(
                          AllocatedAccountsConstants.kVeryLowRisk)
                      .riskTypeColor,
                  riskRatingText: CommonUtils.getRiskType(
                          AllocatedAccountsConstants.kVeryLowRisk)
                      .riskTypeText,
                  allocatedUser: false)
            ],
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
    expect(
        find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_count_text")),
        findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_accountList")),
        findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_account_card")),
        findsOneWidget);

    await tester.tap(find.byType(AllocatedAccountCard));
    await tester.pumpAndSettle();
  });

  testWidgets("renders HomeScreenSearch Popup RecordPTP/MOM Button Tap State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch(
      actions: mockActions,
    );
    final bloc = HomeScreenSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
            searchText: "123456",
            isSearched: true,
            listAccounts: [
              AllocatedAccountEntity(
                  accountName: "Balram",
                  loanAccountNumber: "LOREM123456354",
                  amount: "10000",
                  dDate: "23 Sep 2023",
                  caseType: CaseType.PD,
                  ccReferred: true,
                  openingDPD: "10",
                  currentDPD: "20",
                  riskRatingColor: CommonUtils.getRiskType(
                          AllocatedAccountsConstants.kVeryLowRisk)
                      .riskTypeColor,
                  riskRatingText: CommonUtils.getRiskType(
                          AllocatedAccountsConstants.kVeryLowRisk)
                      .riskTypeText,
                  allocatedUser: false)
            ],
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
    expect(
        find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_count_text")),
        findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_accountList")),
        findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_account_card")),
        findsOneWidget);
    await tester.tap(find.byType(AllocatedAccountCard));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key("k_DialogBoxWidget_UserType")), findsOneWidget);

    await tester.tap(find.text("Record PTP/MOM").first);
    await tester.pumpAndSettle();
  });

  testWidgets("renders HomeScreenSearch Popup Payment Button Tap State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch(
      actions: mockActions,
    );
    final bloc = HomeScreenSearchBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
            searchText: "123456",
            isSearched: true,
            listAccounts: [
              AllocatedAccountEntity(
                  accountName: "Balram",
                  loanAccountNumber: "LOREM123456354",
                  amount: "10000",
                  dDate: "23 Sep 2023",
                  caseType: CaseType.PD,
                  ccReferred: true,
                  openingDPD: "10",
                  currentDPD: "20",
                  riskRatingColor: CommonUtils.getRiskType(
                          AllocatedAccountsConstants.kVeryLowRisk)
                      .riskTypeColor,
                  riskRatingText: CommonUtils.getRiskType(
                          AllocatedAccountsConstants.kVeryLowRisk)
                      .riskTypeText,
                  allocatedUser: false)
            ],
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
    expect(
        find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_count_text")),
        findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_accountList")),
        findsOneWidget);
    expect(find.byKey(const Key("k_home_screen_search_account_card")),
        findsOneWidget);
    await tester.tap(find.byType(AllocatedAccountCard));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key("k_DialogBoxWidget_UserType")), findsOneWidget);

    // TODO: Need to fix this failure later on
    // await tester.tap(find.text(kPayment).first);
    // await tester.pumpAndSettle();
  });
}
