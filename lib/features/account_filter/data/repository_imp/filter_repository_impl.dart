import 'package:flutter/cupertino.dart';

import '../../domain/entities/mainfiltercategory.dart';
import '../../domain/repositories/filter_repository.dart';
import '../datasource/filter_api_datasource.dart';


class FilterRepositoryImpl extends FilterRepository{
  FilterApiDataSource dataSource;

  FilterRepositoryImpl(this.dataSource);

  @override
  Future<List<MainFilterCategory>> fetchFilterData() {
    debugPrint("getFilterData");
    return dataSource.getFilterData();
  }

}