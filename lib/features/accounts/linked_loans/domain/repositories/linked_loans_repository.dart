import "package:network/repository/models/result.dart";

import "../entities/linked_loans_entity.dart";

abstract class LinkedLoansRepository {
  Future<Result<LinkedLoansEntity>> fetchLinkedLoans();
}
