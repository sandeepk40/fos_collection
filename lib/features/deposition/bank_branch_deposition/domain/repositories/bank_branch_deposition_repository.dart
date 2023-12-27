import "package:database/master/tables/bank_master.dart";
import "package:network/repository/models/result.dart";

import "../../data/model/bank_branch_deposition_response_model.dart";
import "../../data/model/user_mapped_bank_response_model.dart";
import "../entities/bank_branch_deposition_entity.dart";

abstract class BankBranchDepositionRepository {
  List<BankMasterDB> getBankBranchAndCodeListInMasterDb(String searchString);
  Future<Result<BankBranchDepositionResponseModel>> submitBankBranchDeposition(
      BankBranchDepositionEntity bankBranchDepositionEntity);
  Future<Result<UserMappedBankResponseModel>> getBankListMappedToUser();
}
