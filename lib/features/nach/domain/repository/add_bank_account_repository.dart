import "package:database/master/tables/bank_master.dart";
import "package:network/repository/models/result.dart";
import "../entities/add_bank_account_entity.dart";

abstract class AddBankAccountRepository {
  Future<Result<dynamic>> submitAddAccount(
      {required AddBankAccountEntity addBankAccountEntity});
  Future<BankMasterDB?> getBankInBankMasterDb(String searchString);
}
