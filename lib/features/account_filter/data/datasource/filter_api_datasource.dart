import '../../domain/entities/mainfiltercategory.dart';

abstract class FilterApiDataSource{
  Future<List<MainFilterCategory>> getFilterData();
}