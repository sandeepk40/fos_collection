import "package:flutter_test/flutter_test.dart";
import "package:database/collection/data_sync/allocated_accounts_filters_db_datasource.dart";
import "package:fos_collection/features/accounts/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:database/collection/data_sync/tables/allocated_accounts_filters_db.dart";
import "package:fos_collection/features/accounts/account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "package:fos_collection/features/accounts/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/accounts/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:mocktail/mocktail.dart";

import "../../../allocated_accounts/presentation/bloc/allocated_accounts_bloc_test.dart";

class MockFiltersDataSource extends Mock implements AllocatedAccountsFiltersRemoteDataSource {}

class MockFiltersDbDataSource extends Mock implements AllocatedAccountsFiltersDbDataSource {}

class MockFilterRepository extends Mock implements AllocatedAccountsFiltersRepository {}

void main() {
  late MockFiltersDataSource mockFiltersDataSource;
  late MockFiltersDbDataSource mockFiltersDbDataSource;
  late MockFilterRepository mockFilterRepository;
  late AllocatedAccountsFiltersRepositoryImpl filterRepositoryImpl;

  setUp(() {
    mockFiltersDataSource = MockFiltersDataSource();
    mockFiltersDbDataSource = MockFiltersDbDataSource();
    mockUserInfoRepository = MockUserInfoRepository();
    mockFilterRepository = MockFilterRepository();
    filterRepositoryImpl =
        AllocatedAccountsFiltersRepositoryImpl(mockFiltersDataSource, mockFiltersDbDataSource, mockUserInfoRepository);
  });

  List<AllocatedAccountsFilterDB> listMasterAllocatedAccountsFilterDB =
      [];
  AllocatedAccountsFilterDB masterAllocatedAccountsFilterDB =
      AllocatedAccountsFilterDB("", "", false, 0);
  listMasterAllocatedAccountsFilterDB.add(masterAllocatedAccountsFilterDB);

  List<CategoryEntity> getListMainCategories() {
    List<CategoryEntity> listMainFilterCategory = [];
    CategoryEntity mainFilterCategory = CategoryEntity(
        name: "", type: "", subCategories: [], viewType: 0, order: 1);
    listMainFilterCategory.add(mainFilterCategory);
    return listMainFilterCategory;
  }

  group("Filter Repository Implementation ", () {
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

    // NOTE:Fix It
    // test("fetchFilterData When exception to save data than get list []", () async {
    //   // Stub the `sound` method.
    //   when(() => mockFilterRepository.fetchFilterData())
    //       .thenAnswer((_) => Future.value([]));
    //
    //   when(() => mockFiltersDbDataSource.fetchFilters())
    //       .thenAnswer((_) => []);
    //
    //   when(() => mockFiltersDataSource.fetchFilterMap())
    //       .thenAnswer((_) => Future.value(getListMainCategories()));
    //
    //   final result = await filterRepositoryImpl.fetchFilterData();
    //   expect(result, []);
    //   //assert
    // });

    test("fetch Filter Data after save in db", () async {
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
    });

  });
}
