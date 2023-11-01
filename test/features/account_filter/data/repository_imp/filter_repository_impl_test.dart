import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/data/datasource/local/filters_db_datasource.dart';
import 'package:fos_collection/features/account_filter/data/datasource/remote/filters_remote_datasource.dart';
import 'package:fos_collection/features/account_filter/data/model/master_allocated_accounts_filter_db.dart';
import 'package:fos_collection/features/account_filter/data/repository_imp/filter_repository_impl.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/domain/repositories/filter_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockFiltersDataSource extends Mock implements FiltersDataSource {}

class MockFiltersDbDataSource extends Mock implements FiltersDbDataSource {}

class MockFilterRepository extends Mock implements FilterRepository {}

void main() {
  late MockFiltersDataSource mockFiltersDataSource;
  late MockFiltersDbDataSource mockFiltersDbDataSource;
  late MockFilterRepository mockFilterRepository;
  late FilterRepositoryImpl filterRepositoryImpl;

  setUp(() {
    mockFiltersDataSource = MockFiltersDataSource();
    mockFiltersDbDataSource = MockFiltersDbDataSource();
    mockFilterRepository = MockFilterRepository();
    filterRepositoryImpl =
        FilterRepositoryImpl(mockFiltersDataSource, mockFiltersDbDataSource);
  });

  List<MasterAllocatedAccountsFilterDB> listMasterAllocatedAccountsFilterDB =
      [];
  MasterAllocatedAccountsFilterDB masterAllocatedAccountsFilterDB =
      MasterAllocatedAccountsFilterDB('', '', false, 0);
  listMasterAllocatedAccountsFilterDB.add(masterAllocatedAccountsFilterDB);

  List<MainFilterCategory> getListMainCategories() {
    List<MainFilterCategory> listMainFilterCategory = [];
    MainFilterCategory mainFilterCategory = MainFilterCategory(
        name: '', type: '', subCategories: [], viewType: 0, order: 1);
    listMainFilterCategory.add(mainFilterCategory);
    return listMainFilterCategory;
  }

  group('Filter Repository Implementation ', () {
    test("fetchFilterData test list is not empty", () async {
      // Stub the `sound` method.
      when(() => mockFilterRepository.fetchFilterData())
          .thenAnswer((_) => Future.value(getListMainCategories()));

      when(() => mockFiltersDbDataSource.fetchFilters())
          .thenAnswer((_) => listMasterAllocatedAccountsFilterDB);

      final result = await filterRepositoryImpl.fetchFilterData();
      //assert
      expect(result.isNotEmpty, getListMainCategories().isNotEmpty);
    });

    test("fetchFilterData When exception to save data than get list []", () async {
      // Stub the `sound` method.
      when(() => mockFilterRepository.fetchFilterData())
          .thenAnswer((_) => Future.value([]));

      when(() => mockFiltersDbDataSource.fetchFilters())
          .thenAnswer((_) => []);

      when(() => mockFiltersDataSource.fetchFilterMap())
          .thenAnswer((_) => Future.value(getListMainCategories()));

      final result = await filterRepositoryImpl.fetchFilterData();
      expect(result, []);
      //assert
    });

    test("fetch Filter Data after save in db", () async {
      // Stub the `sound` method.
      when(() => mockFilterRepository.fetchFilterData())
          .thenAnswer((_) => Future.value(getListMainCategories()));

      when(() => mockFiltersDbDataSource.fetchFilters())
          .thenAnswer((_) => []);

      when(() => mockFiltersDataSource.fetchFilterMap())
          .thenAnswer((_) => Future.value(getListMainCategories()));

      when(() => mockFiltersDbDataSource.saveFilters(any()))
          .thenAnswer((_) => true);

      final result = await filterRepositoryImpl.fetchFilterData();
      expect(result.isNotEmpty, getListMainCategories().isNotEmpty);
      //assert
    });

  });
}
