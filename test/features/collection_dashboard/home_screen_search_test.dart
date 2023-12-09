import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/account_details/presentation/ui/accounts_details_screen.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/home/home_screen_bloc.dart";
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen_search.dart";
import "package:mocktail/mocktail.dart";
import "package:mocktail/mocktail.dart" as mocktail;

class HomeScreenSearchBlocMock
    extends bloc_test.MockBloc<HomeScreenEvent, HomeScreenCompletedState>
    implements HomeScreenBloc {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  Widget makeTestableWidget({Widget? child, required HomeScreenBloc bloc}) {
    return BlocProvider<HomeScreenBloc>(
      create: (context) => bloc,
      child: MaterialApp(home: child),
    );
  }

  late MockBuildContext mockBuildContext;

  setUp(() {
    mockBuildContext = MockBuildContext();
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

  testWidgets("renders HomeScreenSearch Loading State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch();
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
    final page = HomeScreenSearch();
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
    expect(
        find.byKey(const Key("k_home_screen_search_no_data")), findsOneWidget);
  });

  testWidgets("renders HomeScreenSearch Data State",
      (WidgetTester tester) async {
    final page = HomeScreenSearch();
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
                allocatedUser: true
              )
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
  });
}
