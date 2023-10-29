import 'package:dartz/dartz.dart';
import 'package:fos_collection/core/error/collection_exception.dart';

import '../../domain/entities/mainfiltercategory.dart';
import '../../domain/repositories/filter_repository.dart';
import '../datasource/remote/filters_remote_datasource.dart';


class FilterRepositoryImpl extends FilterRepository{
  FiltersDataSource dataSource;

  FilterRepositoryImpl(this.dataSource);

  @override
  Future<List<MainFilterCategory>> fetchFilterData() {
    return dataSource.fetchFilterMap();
  }

}