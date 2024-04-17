import "package:network/repository/models/result.dart";

import "../entities/linked_loan_executive_entity.dart";

abstract class LinkedLoanExecutiveRepository {
  Future<Result<LinkedLoanExecutiveListEntity>> fetchLinkedExecutives(
      {required String clusterId});
}
