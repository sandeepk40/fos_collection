import '../../../../../core/components/filter/domain/category_entity.dart';

abstract class AllocatedAccountsFiltersRepository {
  Future<List<CategoryEntity>> fetchFilterData();
}