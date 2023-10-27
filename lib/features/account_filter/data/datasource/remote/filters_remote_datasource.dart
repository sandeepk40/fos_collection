import 'dart:ffi';

import 'package:dio/dio.dart';
import 'package:fos_collection/core/error/exception_to_failure_mapper.dart';
import 'package:fos_collection/core/network/api_config.dart';
import 'package:fos_collection/features/account_filter/data/model/master_filter_response_model.dart';

import '../../../domain/entities/mainfiltercategory.dart';

abstract class FiltersDataSource {
  Future<List<MainFilterCategory>> fetchFilterMap();
}

class FiltersDataSourceImpl implements FiltersDataSource {
  late Dio dio;

  FiltersDataSourceImpl([Dio? dioObject]) {
    dio = Dio();
  }

  @override
  Future<List<MainFilterCategory>> fetchFilterMap() async {
    Response response = await dio.get(getMasterFiltersUrl);
    if (response.statusCode == 200) {
      List<MainFilterCategory> mainFilterList = <MainFilterCategory>[];
      MasterFilterResponseModel.fromJson(response.data).data?.filterData?.forEach((element) {
        List<SubFilterCategory> subCategories = <SubFilterCategory>[];
        if (element.values?.isEmpty ?? true) {
           element.values?.forEach((filterOptions) {
             subCategories.add(SubFilterCategory(name: filterOptions));
           });
           if(element.type?.isNotEmpty ?? true) {
             String multiSelect = element.multiSelect ?? "true";
             int viewType = 0;
             if(multiSelect == "false") {
               viewType = 2;
             }
             mainFilterList.add(
                 MainFilterCategory(name: element.typeDisplayName ?? "", type: element.type ?? "", subCategories: subCategories, viewType: viewType)
             );
           }
        }
      });
      return mainFilterList;
    } else {
      throw exceptionToFailure(response.statusCode);
    }
  }
}
