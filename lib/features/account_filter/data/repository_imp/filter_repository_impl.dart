import 'package:flutter/cupertino.dart';
import 'package:mfin/feature/filter/filter_repo/filter_repository.dart';

import '../domain/datasource/filter_api_datasource.dart';
import '../domain/entities/mainfiltercategory.dart';

class FilterRepositoryImpl extends FilterRepository{
  FilterApiDataSource dataSource;

  FilterRepositoryImpl(this.dataSource);

  @override
  Future<List<MainFilterCategory>> fetchFilterData() {
    debugPrint("getFilterData");
    return dataSource.getFilterData();
  }

}