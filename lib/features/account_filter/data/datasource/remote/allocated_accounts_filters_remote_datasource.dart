import 'package:dio/dio.dart';
import 'package:fos_collection/core/error/exception_to_failure_mapper.dart';
import 'package:network/networkmanager/dio_network_manager.dart';

import 'package:fos_collection/core/constants/api_config.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:fos_collection/features/account_filter/data/model/allocated_accounts_filters_response_model.dart';

abstract class AllocatedAccountsFiltersRemoteDataSource {
  Future<List<CategoryEntity>> fetchFilterMap();
}

class AllocatedAccountsFiltersDataSourceImpl implements AllocatedAccountsFiltersRemoteDataSource {
  late Dio dio;

  AllocatedAccountsFiltersDataSourceImpl([Dio? dioObject]) {
    dio = dioObject ?? DioClient().dio;
  }

  @override
  Future<List<CategoryEntity>> fetchFilterMap() async {
    try {
      Response response = await dio.get(getMasterFiltersUrl);
      if (response.statusCode == 200) {
        List<CategoryEntity> mainFilterList = <CategoryEntity>[];
        AllocatedAccountsFiltersResponseModel.fromJson(response.data)
            .data
            ?.filterData
            ?.forEach((element) {
          List<SubCategoryEntity> subCategories = <SubCategoryEntity>[];
          if (element.values?.isNotEmpty ?? true) {
            element.values?.forEach((filterOptions) {
              subCategories.add(SubCategoryEntity(name: filterOptions));
            });
            if (element.type?.isNotEmpty ?? true) {
              bool multiSelect = element.multiSelect ?? true;
              int viewType = 0;
              if (!multiSelect) {
                viewType = 2;
              }
              mainFilterList.add(CategoryEntity(
                  name: element.typeDisplayName ?? "",
                  type: element.type ?? "",
                  subCategories: subCategories,
                  order: element.displayOrder ?? 0,
                  viewType: viewType));
            }
          }
        });
        mainFilterList.sort((a, b) => a.order.compareTo(b.order));
        return mainFilterList;
      } else {
        //throw exceptionToFailure(response.statusCode);
        return [];
      }
    } catch (err) {
      return [];
    }
  }
}
