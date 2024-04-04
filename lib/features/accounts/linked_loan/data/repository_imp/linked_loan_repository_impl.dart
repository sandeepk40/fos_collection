import "../../domain/entities/linked_loan_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/linked_loan_repository.dart";

class LinkedLoanRepositoryImpl extends LinkedLoanRepository {
  @override
  Future<Result<LinkedLoanEntity>> fetchLinkedLoans() {
    // TODO: implement fetchLinkedLoans
    throw UnimplementedError();
  }
}
