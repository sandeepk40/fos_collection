import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/home/home_screen_bloc.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart" as mocktail;

class HomeScreenBlocMock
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

  // testWidgets("renders HomeScreen Initial State", (WidgetTester tester) async {
  //   final page = HomeScreen(onToggleButtonTapped: (val) {
  //     1;
  //   });
  //   final bloc = HomeScreenBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(
  //         HomeScreenCompletedState(status: HomeScreenStatus.initial));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_loading_indicator")),
  //       findsOneWidget);
  // });


  // testWidgets("renders HomeScreen AppBar State", (WidgetTester tester) async {
  //   final page = HomeScreen(onToggleButtonTapped: (val) {
  //     1;
  //   });
  //   final bloc = HomeScreenBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(
  //         HomeScreenCompletedState());
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_app_bar")),
  //       findsOneWidget);
  // });


  // testWidgets("renders HomeScreen Failure State", (WidgetTester tester) async {
  //   final page = HomeScreen(onToggleButtonTapped: (val) {
  //     1;
  //   });
  //   final bloc = HomeScreenBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(
  //         HomeScreenCompletedState(status: HomeScreenStatus.failure));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_failure")), findsOneWidget);
  // });

  // testWidgets("renders HomeScreen Data State", (WidgetTester tester) async {
  //   final page = HomeScreen(onToggleButtonTapped: (val) {
  //     1;
  //   });
  //   final bloc = HomeScreenBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
  //           searchText: "123456",
  //           isSearched: true,
  //           userInfoEntity: UserInfoEntity(
  //               isOffline: true,
  //               roleCount: 2,
  //               directReportsDataEntity: [],
  //               rolesDataDataEntity: [],
  //               userDataEntity: UserDataEntity(
  //                   name: "Swapnil",
  //                   branchCode: "HO",
  //                   designationCode: "L4DH",
  //                   empCode: "24004088",
  //                   mailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
  //                   mobileNo: "9678006780")),
  //           listAccounts: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_app_bar")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_data_view")),
  //       findsOneWidget);
  // });
}
