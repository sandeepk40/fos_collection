import "package:collection/collection.dart";
import "package:database/user/user_account_database_connector.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:database/user/user_profile_db.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../common/user/data/models/user_info_response_model.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../domain/entities/category_entity.dart";
import "../../domain/repositories/allocated_accounts_filters_repository.dart";
import "package:database/collection/data_sync/allocated_accounts_filters_db_datasource.dart";
import "../datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:database/collection/data_sync/tables/allocated_accounts_filters_db.dart";

class AllocatedAccountsFiltersRepositoryImpl extends AllocatedAccountsFiltersRepository {
  final AllocatedAccountsFiltersRemoteDataSource dataSource;
  final AllocatedAccountsFiltersDbDataSource dbDataSource;
  final UserInfoRepository userInfoRepository;
 // late final UserAccountDatabaseConnector userAccountDatabaseConnectorImpl;


  AllocatedAccountsFiltersRepositoryImpl(this.dataSource, this.dbDataSource, this.userInfoRepository);

  @override
  Future<List<CategoryEntity>> fetchFilterData() async {
    // final UserProfileDB userProfileDB =
    // userAccountDatabaseConnectorImpl.queryUserInfo();
    var userInfo = await userInfoRepository?.getUserInfo();
    var reporteeList = userInfo?.reporteesList ?? [];
    var filters = dbDataSource.fetchFilters();
    if (filters.isNotEmpty) {
      return dbMapToModel(filters);
    } else {
      try {
        var filters = await dataSource.fetchFilterMap();
        var filterByFE = filters
            .firstWhereOrNull((element) => element.name == kMapKeyFilterByFE);

        filterByFE = CategoryEntity(name: "Filter by FE", type: "test", subCategories: [], viewType: 1, order: 6);
        if (filterByFE != null) {
          if (userInfo?.isSupervisor() ?? false) {
            var selectAll = SubCategoryEntity(name: kSelectAll);
            var myContracts = SubCategoryEntity(name: kMyContracts, sapCode: userInfo?.empCode?.toString() ?? "");
            filterByFE.subCategories?.add(selectAll);
            filterByFE.subCategories?.add(myContracts);
            if (reporteeList != null) {
              for (int i = 0; i <= reporteeList.length; i++) {
                var subCategory =
                    SubCategoryEntity(name: reporteeList[i].userName ?? "",sapCode: reporteeList[i].sapCode ?? "" );
                filterByFE.subCategories?.add(subCategory);
              }
            }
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

  List<CategoryEntity> dbMapToModel(List<AllocatedAccountsFilterDB> dbModels) {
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
