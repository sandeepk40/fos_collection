import "package:database/master/tables/bank_master.dart";
import "package:network/repository/models/result.dart";

import "../../../common/data/model/bank_branch_deposition_response_model.dart";
import "../entities/bank_branch_deposition_entity.dart";
import "../entities/mapped_bank_detail_entity.dart";

abstract class BankBranchDepositionRepository {
  List<BankMasterDB> getBankBranchAndCodeListInMasterDb(String searchString);
  Future<Result<BankBranchDepositionResponseModel>> submitBankBranchDeposition(
      BankBranchDepositionEntity bankBranchDepositionEntity);
  Future<Result<List<MappedBankDetailEntity>>> getBankListMappedToUser();
}
