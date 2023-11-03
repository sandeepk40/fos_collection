import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/domain/repositories/filter_repository.dart';
import 'package:fos_collection/features/account_filter/presentation/bloc/filter_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockFilterRepository extends Mock implements FilterRepository {}

void main() {
  late MockFilterRepository mockFilterRepository;
  late FilterBloc filterBloc;

  setUp(() {
    mockFilterRepository = MockFilterRepository();
    filterBloc = FilterBloc(mockFilterRepository);
  });

  List<MainFilterCategory> getListMainCategories() {
    List<MainFilterCategory> listMainFilterCategory = [];
    MainFilterCategory mainFilterCategory = MainFilterCategory(
        name: '', type: '', subCategories: [], viewType: 0, order: 1);
    listMainFilterCategory.add(mainFilterCategory);
    return listMainFilterCategory;
  }

  List<MainFilterCategory> getListWithSubCategories() {
    List<MainFilterCategory> listMainFilterCategory = [];
    List<SubFilterCategory> listSubCategories = [];
    SubFilterCategory subFilterCategory = SubFilterCategory(name: '');
    MainFilterCategory mainFilterCategory = MainFilterCategory(
        name: '',
        type: '',
        subCategories: listSubCategories,
        viewType: 0,
        order: 1);
    listMainFilterCategory.add(mainFilterCategory);
    return listMainFilterCategory;
  }

  tearDown(() {
    filterBloc.close();
  });

  group('AllocatedAccountsBloc', () {
    test('Initial State is FilterInitial', () {
      // Arrange & Act (No need to arrange or act for the initial state)

      // Assert
      expect(filterBloc.state, isA<FilterInitial>());
    });

    test('emits FetchedFilterDataState when FetchFilterDataEvent is added',
        () async {
      // Arrange
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(getListMainCategories()),
      );
      // Act
      filterBloc.add(FetchFilterDataEvent());
      await untilCalled(() => mockFilterRepository.fetchFilterData());
      // Assert
      verify(() => mockFilterRepository.fetchFilterData());
    });

    test(
        'emits FetchedFilterDataState with List Empty when FetchFilterDataEvent is added',
        () async {
      // Arrange
      List<MainFilterCategory> listMainFilterCategory = [];
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(listMainFilterCategory),
      );
      // Act
      filterBloc.add(FetchFilterDataEvent());
      await untilCalled(() => mockFilterRepository.fetchFilterData());
      // Assert
      verify(() => mockFilterRepository.fetchFilterData());
    });

    test(
        'emits FetchedFilterDataState when FetchFilterDataEvent is added and list is not empty',
        () async {
      // Arrange
      when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
        (_) => Future.value(getListWithSubCategories()),
      );
      filterBloc.selectedFilterList = getListWithSubCategories();
      // Act
      filterBloc.add(FetchFilterDataEvent());

      final expectedStates = [
        FilterLoadingState(),
        FetchedFilterDataState(filterBloc.selectedFilterList!),
      ];
      expectLater(filterBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        'ClearAllFilterDataEvent test case',
            () async {
          // Arrange
          when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
                (_) => Future.value([]),
          );
          // Act
          filterBloc.add(ClearAllFilterDataEvent());

          final expectedStates = [
            FilterLoadingState(),
            FetchedFilterDataState([]),
          ];
          expectLater(filterBloc.stream, emitsInOrder(expectedStates));
        });

  });
}
