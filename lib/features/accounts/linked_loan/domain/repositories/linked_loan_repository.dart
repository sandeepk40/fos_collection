import "package:network/repository/models/result.dart";
import "../entities/linked_loan_entity.dart";

abstract class LinkedLoanRepository {
  Future<Result<LinkedLoanDataEntity>> fetchLinkedLoans(
    String clusterId,
    String hpaNo,
  );
}
