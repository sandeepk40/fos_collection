import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/accounts/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:fos_collection/features/accounts/account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart";
import "package:mocktail/mocktail.dart";

class MockFilterRepository extends Mock implements AllocatedAccountsFiltersRepository {}

void main() {
  late MockFilterRepository mockFilterRepository;
  late AllocatedAccountsFilterBloc filterBloc;

  setUp(() {
    mockFilterRepository = MockFilterRepository();
    filterBloc = AllocatedAccountsFilterBloc();
  });

  List<CategoryEntity> getListMainCategories() {
    List<CategoryEntity> listMainFilterCategory = [];
    CategoryEntity mainFilterCategory = CategoryEntity(
        name: "", type: "", subCategories: [], viewType: 0, order: 1);
    listMainFilterCategory.add(mainFilterCategory);
    return listMainFilterCategory;
  }

  List<CategoryEntity> getListWithSubCategories() {
    List<CategoryEntity> listMainFilterCategory = [];
    List<SubCategoryEntity> listSubCategories = [];
    SubCategoryEntity subFilterCategory = SubCategoryEntity(name: "");
    CategoryEntity mainFilterCategory = CategoryEntity(
        name: "",
        type: "",
        subCategories: listSubCategories,
        viewType: 0,
        order: 1);
    listMainFilterCategory.add(mainFilterCategory);
    return listMainFilterCategory;
  }

  tearDown(() {
    filterBloc.close();
  });

  group("AllocatedAccountsBloc", () {
    test("Initial State is FilterInitial", () {
      // Arrange & Act (No need to arrange or act for the initial state)

      // Assert
      expect(filterBloc.state, isA<FilterDataState>());
    });

    test("test if UpdateFilterDateEvent updates the filterBloc.filterDataList",
        () async {
      // Arrange

      // Act
      filterBloc.add(UpdateFilterDateEvent(filterList: getListMainCategories(),isSortOptionSelected: true));
      await Future.delayed(const Duration(seconds: 1), (){});
      // Assert
      assert(filterBloc.filterDataList?.first.name.isEmpty == true);
    });

    test(
        "check if UpdateSelectedCategoryEvent is added and list is not empty",
        () async* {
      // Arrange
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(getListWithSubCategories()),
      );
      // filterBloc = getListWithSubCategories();
      // Act
      filterBloc.add(UpdateSelectedCategoryEvent(selectedFilter: getListMainCategories().first,selectedIndex: 1));

      final expectedStates = [
        FilterDataState(filterList: [],status: FilterDataStatus.valueUpdated,currentSelectedFilterIndex: 1),
      ];
      expectLater(filterBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "check if UpdateSelectedSubCategoryEvent is added and list is not empty",
        () async* {
      // Arrange
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(getListWithSubCategories()),
      );
      // filterBloc = getListWithSubCategories();
      // Act
      filterBloc.add(UpdateSelectedSubCategoryEvent(selectedFilter: SubCategoryEntity(name: "test")));

      final expectedStates = [
        FilterDataState(filterList: [],status: FilterDataStatus.valueUpdated,currentSelectedFilterIndex: 1),
      ];
      expectLater(filterBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "ResetFilterDataEvent test case",
            () async* {

          // Act
              filterBloc.add(ResetFilterDataEvent());

          final expectedStates = [
            FilterDataState(),
          ];
          expectLater(filterBloc.stream, emitsInOrder(expectedStates));
        });

  });
}
