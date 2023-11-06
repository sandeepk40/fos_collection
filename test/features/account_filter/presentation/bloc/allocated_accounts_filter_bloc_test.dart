import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:fos_collection/features/account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart";
import "package:mocktail/mocktail.dart";

class MockFilterRepository extends Mock implements AllocatedAccountsFiltersRepository {}

void main() {
  late MockFilterRepository mockFilterRepository;
  late AllocatedAccountsFilterBloc filterBloc;

  setUp(() {
    mockFilterRepository = MockFilterRepository();
    filterBloc = AllocatedAccountsFilterBloc(mockFilterRepository);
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
      expect(filterBloc.state, isA<FilterInitial>());
    });

    test("emits FetchedFilterDataState when FetchFilterDataEvent is added",
        () async {
      // Arrange
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(getListMainCategories()),
      );
      // Act
      filterBloc.add(FetchAllocatedAccountsFilterDataEvent());
      await untilCalled(() => mockFilterRepository.fetchFilterData());
      // Assert
      verify(() => mockFilterRepository.fetchFilterData());
    });

    test(
        "emits FetchedFilterDataState with List Empty when FetchFilterDataEvent is added",
        () async {
      // Arrange
      List<CategoryEntity> listMainFilterCategory = [];
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(listMainFilterCategory),
      );
      // Act
      filterBloc.add(FetchAllocatedAccountsFilterDataEvent());
      await untilCalled(() => mockFilterRepository.fetchFilterData());
      // Assert
      verify(() => mockFilterRepository.fetchFilterData());
    });

    test(
        "emits FetchedFilterDataState when FetchFilterDataEvent is added and list is not empty",
        () async {
      // Arrange
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(getListWithSubCategories()),
      );
      filterBloc.selectedFilterList = getListWithSubCategories();
      // Act
      filterBloc.add(FetchAllocatedAccountsFilterDataEvent());

      final expectedStates = [
        FilterLoadingState(),
        FetchedAllocatedAccountsFilterDataState(filterBloc.selectedFilterList!),
      ];
      expectLater(filterBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "ClearAllFilterDataEvent test case",
            () async {
          // Arrange
          when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
                (_) => Future.value([]),
          );
          // Act
          filterBloc.add(ClearAllAllocatedAccountsFilterDataEvent());

          final expectedStates = [
            FilterLoadingState(),
            FetchedAllocatedAccountsFilterDataState([]),
          ];
          expectLater(filterBloc.stream, emitsInOrder(expectedStates));
        });

  });
}
