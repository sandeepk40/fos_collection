import "../../../../common/user/data/models/user_info_response_model.dart";
import "../entities/category_entity.dart";

abstract class AllocatedAccountsFiltersRepository {
  Future<List<CategoryEntity>> fetchFilterData(List<Reportee>? repotees);
}