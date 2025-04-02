import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/home/home_screen_bloc.dart";
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen_search.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:mocktail/mocktail.dart" as mocktail;

import "../common/testable_widget_wrapper.dart";
import "mock_data/mock_home_screen_search_data_source.dart";

class HomeScreenSearchBlocMock
    extends bloc_test.MockBloc<HomeScreenEvent, HomeScreenCompletedState>
    implements HomeScreenBloc {}

class CloudTelephonyBlocMock
    extends bloc_test.MockBloc<CloudTelephonyEvent, CloudTelephonyDataState>
    implements CloudTelephonyBloc {}

class CollectionDashboardBlocMock extends bloc_test
    .MockBloc<CollectionDashboardEvent, CollectionDashboardDataState>
    implements CollectionDashboardBloc {}

class MockBuildContext extends Mock implements BuildContext {}

void main() async {
  Widget makeTestableWidget({
    required Widget child,
    required HomeScreenBloc homeBloc,
    required CloudTelephonyBloc cloudTelephonyBloc,
    required CollectionDashboardBloc collectionBloc,
    MockNavigatorObserver? navigatorObserver,
  }) {
    return TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<HomeScreenBloc>(create: (_) => homeBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
          BlocProvider<CollectionDashboardBloc>(create: (_) => collectionBloc),
        ],
        child: child,
      ),
    );
  }

  late MockHomeScreenSearchActions mockActions;

  setUp(() {
    mockActions = MockHomeScreenSearchActions();
  });

  // testWidgets("renders HomeScreenSearch Initial State",
  //     (WidgetTester tester) async {
  //   final page = HomeScreenSearch();
  //   final bloc = HomeScreenSearchBlocMock();
  //   final collectionBloc = CollectionDashboardBlocMock();
  //   final cloudBloc = CloudTelephonyBlocMock();

  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(
  //         HomeScreenCompletedState(status: HomeScreenStatus.initial));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       homeBloc: bloc,
  //       cloudTelephonyBloc: cloudBloc,
  //       collectionBloc: collectionBloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
  //   expect(
  //       find.byKey(const Key("k_home_screen_search_initial")), findsOneWidget);
  // });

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

  // testWidgets("renders HomeScreenSearch Loading State",
  //     (WidgetTester tester) async {
  //   final page = HomeScreenSearch(
  //     actions: mockActions,
  //   );
  //   final bloc = HomeScreenSearchBlocMock();
  //   final cloudBloc = CloudTelephonyBlocMock();
  //   final collectionBloc = CollectionDashboardBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
  //           searchText: "123456",
  //           status: HomeScreenStatus.searchLoading,
  //           listAccounts: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       homeBloc: bloc,
  //       cloudTelephonyBloc: cloudBloc,
  //       collectionBloc: collectionBloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_loading_indicator")),
  //       findsOneWidget);
  // });

  // testWidgets("renders HomeScreenSearch NoData State",
  //     (WidgetTester tester) async {
  //   final page = HomeScreenSearch(
  //     actions: mockActions,
  //   );
  //   final bloc = HomeScreenSearchBlocMock();
  //   final cloudBloc = CloudTelephonyBlocMock();
  //   final collectionBloc = CollectionDashboardBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
  //           searchText: "123456",
  //           listAccounts: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       homeBloc: bloc,
  //       cloudTelephonyBloc: cloudBloc,
  //       collectionBloc: collectionBloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
  // });

  // testWidgets("renders HomeScreenSearch Data State",
  //     (WidgetTester tester) async {
  //   final page = HomeScreenSearch(
  //     actions: mockActions,
  //   );
  //   final bloc = HomeScreenSearchBlocMock();
  //   final cloudBloc = CloudTelephonyBlocMock();
  //   final collectionBloc = CollectionDashboardBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
  //           searchText: "123456",
  //           isSearched: true,
  //           listAccounts: [
  //             AllocatedAccountEntity(
  //                 accountName: "Balram",
  //                 loanAccountNumber: "LOREM123456354",
  //                 amount: "10000",
  //                 dDate: "23 Sep 2023",
  //                 caseType: CaseType.pd,
  //                 ccReferred: true,
  //                 openingDPD: "10",
  //                 currentDPD: "20",
  //                 riskRatingColor: AllocatedAccountsUtils.getRiskType(
  //                         AllocatedAccountsConstants.kVeryLowRisk)
  //                     .riskTypeColor,
  //                 riskRatingText: AllocatedAccountsUtils.getRiskType(
  //                         AllocatedAccountsConstants.kVeryLowRisk)
  //                     .riskTypeText,
  //                 allocatedUser: false)
  //           ],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       homeBloc: bloc,
  //       cloudTelephonyBloc: cloudBloc,
  //       collectionBloc: collectionBloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_count_text")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_accountList")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_account_card")),
  //       findsOneWidget);

  //   await tester.tap(find.byType(AllocatedAccountCard));
  //   await tester.pumpAndSettle();
  // });

  // testWidgets("renders HomeScreenSearch Popup RecordPTP/MOM Button Tap State",
  //     (WidgetTester tester) async {
  //   final page = HomeScreenSearch(
  //     actions: mockActions,
  //   );
  //   final bloc = HomeScreenSearchBlocMock();
  //   final cloudBloc = CloudTelephonyBlocMock();
  //   final collectionBloc = CollectionDashboardBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
  //           searchText: "123456",
  //           isSearched: true,
  //           listAccounts: [
  //             AllocatedAccountEntity(
  //                 accountName: "Balram",
  //                 loanAccountNumber: "LOREM123456354",
  //                 amount: "10000",
  //                 dDate: "23 Sep 2023",
  //                 caseType: CaseType.pd,
  //                 ccReferred: true,
  //                 openingDPD: "10",
  //                 currentDPD: "20",
  //                 riskRatingColor: AllocatedAccountsUtils.getRiskType(
  //                         AllocatedAccountsConstants.kVeryLowRisk)
  //                     .riskTypeColor,
  //                 riskRatingText: AllocatedAccountsUtils.getRiskType(
  //                         AllocatedAccountsConstants.kVeryLowRisk)
  //                     .riskTypeText,
  //                 allocatedUser: false)
  //           ],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       homeBloc: bloc,
  //       cloudTelephonyBloc: cloudBloc,
  //       collectionBloc: collectionBloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_count_text")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_accountList")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_account_card")),
  //       findsOneWidget);
  //   await tester.tap(find.byType(AllocatedAccountCard));
  //   await tester.pumpAndSettle();
  //   expect(find.byKey(const Key("k_DialogBoxWidget_UserType")), findsOneWidget);

  //   await tester.tap(find.text("Record PTP/MOM").first);
  //   await tester.pumpAndSettle();
  // });

  // testWidgets("renders HomeScreenSearch Popup Payment Button Tap State",
  //     (WidgetTester tester) async {
  //   final page = HomeScreenSearch(
  //     actions: mockActions,
  //   );
  //   final bloc = HomeScreenSearchBlocMock();
  //   final cloudBloc = CloudTelephonyBlocMock();
  //   final collectionBloc = CollectionDashboardBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
  //           searchText: "123456",
  //           isSearched: true,
  //           listAccounts: [
  //             AllocatedAccountEntity(
  //                 accountName: "Balram",
  //                 loanAccountNumber: "LOREM123456354",
  //                 amount: "10000",
  //                 dDate: "23 Sep 2023",
  //                 caseType: CaseType.pd,
  //                 ccReferred: true,
  //                 openingDPD: "10",
  //                 currentDPD: "20",
  //                 riskRatingColor: AllocatedAccountsUtils.getRiskType(
  //                         AllocatedAccountsConstants.kVeryLowRisk)
  //                     .riskTypeColor,
  //                 riskRatingText: AllocatedAccountsUtils.getRiskType(
  //                         AllocatedAccountsConstants.kVeryLowRisk)
  //                     .riskTypeText,
  //                 allocatedUser: false)
  //           ],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       homeBloc: bloc,
  //       cloudTelephonyBloc: cloudBloc,
  //       collectionBloc: collectionBloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_search_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_count_text")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_accountList")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_search_account_card")),
  //       findsOneWidget);
  //   await tester.tap(find.byType(AllocatedAccountCard));
  //   await tester.pumpAndSettle();
  //   expect(find.byKey(const Key("k_DialogBoxWidget_UserType")), findsOneWidget);

  //   // TODO: Need to fix this failure later on
  //   // await tester.tap(find.text(kPayment).first);
  //   // await tester.pumpAndSettle();
  // });
}
