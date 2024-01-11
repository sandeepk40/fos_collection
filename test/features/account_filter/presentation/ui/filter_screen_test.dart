import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/accounts/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/accounts/account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart";
import "package:fos_collection/features/accounts/account_filter/presentation/ui/filter_screen.dart";
import "package:mocktail/mocktail.dart" as mocktail;
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";

import '../../../common/testable_widget_wrapper.dart';

class AllocatedAccountsFilterBlocMock
    extends bloc_test.MockBloc<AllocatedAccountsFilterEvent, FilterDataState>
    implements AllocatedAccountsFilterBloc {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  Widget makeTestableWidget(
      {required Widget child, required AllocatedAccountsFilterBloc bloc}) {
    return BlocProvider<AllocatedAccountsFilterBloc>(
      create: (context) => bloc,
      child: TestableWidgetWrapper(
        childWidget: MediaQuery(
            data: MediaQueryData(),
            child:
                Directionality(textDirection: TextDirection.ltr, child: child)),
      ),
    );
  }

  late MockBuildContext mockBuildContext;

  setUp(() {
    mockBuildContext = MockBuildContext();
  });

  List<SubCategoryEntity> items = [
    SubCategoryEntity(name: "High"),
    SubCategoryEntity(name: "Medium"),
    SubCategoryEntity(name: "Low"),
  ];

  List<CategoryEntity>? filterData = [
    CategoryEntity(
        name: "Collection Status",
        type: "CollectionStatus",
        subCategories: items,
        viewType: 0,
        order: 0,
        isSelected: true)
  ];

  testWidgets("renders RecordPtpMomInitial State", (WidgetTester tester) async {
    final page =
        FilterScreen(filterData, (selectedFilters) => null, () => null);
    final bloc = AllocatedAccountsFilterBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(FilterDataState(
          filterList: [],
          status: FilterDataStatus.loaded,
          currentSelectedFilterIndex: 0));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(AllocatedAccountsWidgetKeys.filterAndSortKey),
        findsOneWidget);
  });

  testWidgets("renders PtpMomFieldChangeState State",
      (WidgetTester tester) async {
    final page =
        FilterScreen(filterData, (selectedFilters) => null, () => null);
    final bloc = AllocatedAccountsFilterBlocMock();
    try {
      // arrange
      mocktail.when(() => bloc.state).thenReturn(FilterDataState(
          filterList: filterData,
          currentSelectedFilterIndex: 0,
          status: FilterDataStatus.loaded));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byKey(AllocatedAccountsWidgetKeys.filterAndSortKey),
        findsOneWidget);
  });
}
