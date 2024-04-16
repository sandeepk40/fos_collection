import "package:network/repository/models/result.dart";

import "../../../../../core/components/filter/domain/category_entity.dart";

abstract class LinkedLoanFilterRepository {
  Future<Result<List<CategoryEntity>>> fetchLinkedLoansFilterData();
}
