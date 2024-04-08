import "package:network/repository/models/result.dart";

import "../../../../../core/components/filter/domain/category_entity.dart";
import "../entities/linked_loan_entity.dart";

abstract class LinkedLoanRepository {
  Future<Result<LinkedLoanEntity>> fetchLinkedLoans();
  Future<Result<List<CategoryEntity>>> fetchLinkedLoansFilterData();
}
