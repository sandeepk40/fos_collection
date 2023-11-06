import "../entities/category_entity.dart";

abstract class AllocatedAccountsFiltersRepository {
  Future<List<CategoryEntity>> fetchFilterData();
}