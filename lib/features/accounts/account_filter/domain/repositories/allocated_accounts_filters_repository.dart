import "package:dls/widgets/filter/domain/category_entity.dart";

abstract class AllocatedAccountsFiltersRepository {
  Future<List<CategoryEntity>> fetchFilterData();
}
