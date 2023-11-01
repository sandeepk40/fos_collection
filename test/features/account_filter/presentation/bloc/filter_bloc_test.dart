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

  test('Emits FetchedFilterDataState when FilterAppliedEvent is added',
      () async {
    List<MainFilterCategory> listMainFilterCategory = [];
    when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
      (_) => Future.value(listMainFilterCategory),
    );
    // Act
    filterBloc.add(FilterAppliedEvent(listMainFilterCategory));
    await untilCalled(() => mockFilterRepository.fetchFilterData());
    // Assert
    verify(() => mockFilterRepository.fetchFilterData());
  });

  test('Emits FetchedFilterDataState when FilterAppliedEvent is added',
      () async {
    List<MainFilterCategory> listMainFilterCategory = [];
    var event = FilterAppliedEvent(listMainFilterCategory);
    filterBloc.add(event);
    when(() => mockFilterRepository.fetchFilterData()).thenAnswer(
      (_) => Future.value(event.filterData),
    );
    // Act
    expectLater(
        filterBloc.stream,
        emitsInOrder([
          FilterLoadingState(),
          FetchedFilterDataState(listMainFilterCategory)
        ]));
  });

}
