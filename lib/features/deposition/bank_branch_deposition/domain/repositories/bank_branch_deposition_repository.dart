import "package:database/master/tables/bank_master.dart";
import "package:network/repository/models/result.dart";

import "../entities/bank_branch_deposition_entity.dart";

abstract class BankBranchDepositionRepository {
  List<BankMasterDB> getBankBranchAndCodeListInMasterDb(String searchString);
  Future<Result<BankBranchDepositionEntity>> fetchBankBranchDepositionDetail();
}
