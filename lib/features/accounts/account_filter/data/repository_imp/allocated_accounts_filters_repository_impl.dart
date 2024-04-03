import "../../domain/entities/category_entity.dart";
import "../../domain/repositories/allocated_accounts_filters_repository.dart";
import "package:database/collection/data_sync/allocated_accounts_filters_db_datasource.dart";
import "../datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:database/collection/data_sync/tables/allocated_accounts_filters_db.dart";

class AllocatedAccountsFiltersRepositoryImpl extends AllocatedAccountsFiltersRepository {
  final AllocatedAccountsFiltersRemoteDataSource dataSource;
  final AllocatedAccountsFiltersDbDataSource dbDataSource;

  AllocatedAccountsFiltersRepositoryImpl(this.dataSource, this.dbDataSource);

  @override
  Future<List<CategoryEntity>> fetchFilterData() async {
    var filters = dbDataSource.fetchFilters();
    filters.add(AllocatedAccountsFilterDB('Supervisor referred', "Supervisor referred", true, 1,values: [
        "Pending request", "FE revisit" , "Supervisor self visit", "Supervisor joint visit"
    ]));
    filters.add(AllocatedAccountsFilterDB('Filter By FE', "Filter By FE", true, 1,values: [
    ]));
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
        .map((e) {
          print("\n type ${e.type},typeDisplayName ${e.typeDisplayName},multiSelect ${ e.multiSelect} values ${e.values.map((e) {
            print("${e}");
            return e;
          }).toList()}");
          return CategoryEntity(
              type: e.type,
              name: e.typeDisplayName,
              viewType: e.multiSelect ? 0 : 2,
              order: e.displayOrder,
              subCategories: e.values
                  .map((value) => SubCategoryEntity(name: value))
                  .toList(),
            );
        })
        .toList();
  }
}
