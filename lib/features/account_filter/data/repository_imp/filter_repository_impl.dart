import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/collection_exception.dart';

import '../../domain/entities/mainfiltercategory.dart';
import '../../domain/repositories/filter_repository.dart';
import '../datasource/local/filters_db_datasource.dart';
import '../datasource/remote/filters_remote_datasource.dart';
import '../model/master_allocated_accounts_filter_db.dart';

class FilterRepositoryImpl extends FilterRepository {
  final FiltersDataSource dataSource;
  final FiltersDbDataSource dbDataSource;

  FilterRepositoryImpl(this.dataSource, this.dbDataSource);

  @override
  Future<List<MainFilterCategory>> fetchFilterData() async {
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

  List<MasterAllocatedAccountsFilterDB> modelMapToDB(
      List<MainFilterCategory> mainFilterCategories) {
    return mainFilterCategories
        .map(
          (e) => MasterAllocatedAccountsFilterDB(
            e.type,
            e.name,
            e.viewType == 2 ? false : true,
            e.order,
            values: e.subCategories?.map((sub) => sub.name) ?? [],
          ),
        )
        .toList();
  }

  List<MainFilterCategory> dbMapToModel(
      List<MasterAllocatedAccountsFilterDB> dbModels) {
    return dbModels
        .map((e) => MainFilterCategory(
              type: e.type,
              name: e.typeDisplayName,
              viewType: e.multiSelect ? 0 : 2,
              order: e.displayOrder,
              subCategories: e.values
                  .map((value) => SubFilterCategory(name: value))
                  .toList(),
            ))
        .toList();
  }
}
