import "package:network/repository/models/result.dart";

import "../../data/model/bank_branch_deposition_response_model.dart";
import "../entities/bank_branch_deposition_entity.dart";

abstract class BankBranchDepositionRepository {
  Future<Result<BankBranchDepositionResponseModel>> submitBankBranchDeposition(
      BankBranchDepositionEntity bankBranchDepositionEntity);
}
