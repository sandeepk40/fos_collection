import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:fos_collection/features/account_filter/domain/repositories/allocated_accounts_filters_repository.dart';
import 'package:fos_collection/features/account_filter/data/datasource/local/allocated_accounts_filters_db_datasource.dart';
import 'package:fos_collection/features/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart';
import 'package:fos_collection/features/account_filter/data/model/allocated_accounts_filters_db.dart';

class AllocatedAccountsFiltersRepositoryImpl extends AllocatedAccountsFiltersRepository {
  final AllocatedAccountsFiltersRemoteDataSource dataSource;
  final AllocatedAccountsFiltersDbDataSource dbDataSource;

  AllocatedAccountsFiltersRepositoryImpl(this.dataSource, this.dbDataSource);

  @override
  Future<List<CategoryEntity>> fetchFilterData() async {
    var filters = dbDataSource.fetchFilters();
    if (filters.isNotEmpty) {
      return dbMapToModel(filters);
    } else {
      try {
        var filters = await dataSource.fetchFilterMap();

        var filterData = modelMapToDB(filters);
        dbDataSource.saveFilters(filterData);

        return filters;
      } catch (err) {
        return [];
      }
    }
  }

  List<AllocatedAccountsFilterDB> modelMapToDB(
      List<CategoryEntity> mainFilterCategories) {
    return mainFilterCategories
        .map(
          (e) => AllocatedAccountsFilterDB(
            e.type,
            e.name,
            e.viewType == 2 ? false : true,
            e.order,
            values: e.subCategories?.map((sub) => sub.name) ?? [],
          ),
        )
        .toList();
  }

  List<CategoryEntity> dbMapToModel(
      List<AllocatedAccountsFilterDB> dbModels) {
    return dbModels
        .map((e) => CategoryEntity(
              type: e.type,
              name: e.typeDisplayName,
              viewType: e.multiSelect ? 0 : 2,
              order: e.displayOrder,
              subCategories: e.values
                  .map((value) => SubCategoryEntity(name: value))
                  .toList(),
            ))
        .toList();
  }
}
