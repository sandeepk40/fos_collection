import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/ui/view_pay_in_slip_screen.dart";
import "package:mocktail/mocktail.dart" as mocktail;
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";

class ViewPayInSlipBlocMock
    extends bloc_test.MockBloc<ViewPayInSlipEvent, ViewPayInSlipState>
    implements ViewPayInSlipBloc {}

class MockBuildContext extends Mock implements BuildContext {}

// TODO: Needs to update the test cases according to allocated accounts test cases
void main() {
  List<ViewPayInSlipEntity> listViewPayInSlipEntity = [
    ViewPayInSlipEntity(
      payInSlipNo: "75628889423937490",
      status: ViewPayInSlipType.pending.text,
      statusType: ViewPayInSlipType.pending,
      statusColor: ViewPayInSlipType.pending.color,
      totalAmount: 50000,
      pisCreationDate: "24 May 2023",
      placeOfDeposit: "Bank",
      branch: "HDFC - CA - 002323223",
    ),
    ViewPayInSlipEntity(
      payInSlipNo: "76738889423937877",
      status: ViewPayInSlipType.pending.text,
      statusType: ViewPayInSlipType.pending,
      statusColor: ViewPayInSlipType.pending.color,
      totalAmount: 88000,
      pisCreationDate: "10 September 2023",
      placeOfDeposit: "MMFSL",
      branch: "KOTAK - CA - THANE",
      reason: "",
    ),
  ];

  Widget makeTestableWidget(
      {required Widget child, required ViewPayInSlipBloc bloc}) {
    return BlocProvider<ViewPayInSlipBloc>(
      create: (context) => bloc,
      child: TestableWidgetWrapper(childWidget: child),
    );
  }

  late MockBuildContext mockBuildContext;

  setUp(() {
    mockBuildContext = MockBuildContext();
  });

  testWidgets("renders ViewPayInSlipInitial State",
      (WidgetTester tester) async {
    final page = ViewPayInSlipScreen();
    final bloc = ViewPayInSlipBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(ViewPayInSlipInitialState());
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(ViewPayInSlipWidgetKeys.scaffold), findsOneWidget);
    expect(find.byKey(ViewPayInSlipWidgetKeys.chipFilter), findsOneWidget);
    expect(
        find.byKey(ViewPayInSlipWidgetKeys.loadingIndicator), findsOneWidget);
  });

  testWidgets("renders ViewPayInSlipLoaded State", (WidgetTester tester) async {
    final page = ViewPayInSlipScreen();
    final bloc = ViewPayInSlipBlocMock();
    try {
      // arrange
      mocktail
          .when(() => bloc.state)
          .thenReturn(ViewPayInSlipLoadedState(listViewPayInSlipEntity));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(ViewPayInSlipWidgetKeys.listview), findsOneWidget);
  });

  testWidgets("renders ViewPayInSlipLoaded State With Empty Data",
      (WidgetTester tester) async {
    final page = ViewPayInSlipScreen();
    final bloc = ViewPayInSlipBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(ViewPayInSlipLoadedState([]));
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
        find.byKey(AllocatedAccountsWidgetKeys.noDataFoundKey), findsOneWidget);
  });
}
