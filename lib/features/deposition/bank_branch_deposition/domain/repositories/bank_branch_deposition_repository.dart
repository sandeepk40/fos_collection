import "package:network/repository/models/result.dart";

import "../entities/bank_branch_deposition_entity.dart";

abstract class BankBranchDepositionRepository {
  Future<Result<BankBranchDepositionEntity>> fetchBankBranchDepositionDetail();
}
