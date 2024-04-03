
import "package:collection/collection.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../common/user/data/models/user_info_response_model.dart";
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
  Future<List<CategoryEntity>> fetchFilterData(List<Reportee> reportees) async {
    var filters = dbDataSource.fetchFilters();
    if (filters.isNotEmpty) {
      return dbMapToModel(filters);
    } else {
      try {
        var filters = await dataSource.fetchFilterMap();
        var filterByFE = filters.firstWhereOrNull((element) => element.name == kMapKeyFilterByFE);
        var selectAll = SubCategoryEntity(name: kSelectAll);
        var myContracts = SubCategoryEntity(name: kMyContracts);
        filterByFE?.subCategories?.add(selectAll);
        filterByFE?.subCategories?.add(myContracts);
        if(reportees != null){
          for(int i = 0; i <= reportees.length; i++) {
            var subCategory = SubCategoryEntity(name:reportees[i].userName ?? "" );
            filterByFE?.subCategories?.add(subCategory);
          }
        }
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
