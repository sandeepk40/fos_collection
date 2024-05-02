import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:network/repository/models/result.dart";

abstract class LinkedLoanFilterRepository {
  Future<Result<List<CategoryEntity>>> fetchLinkedLoansFilterData();
}
