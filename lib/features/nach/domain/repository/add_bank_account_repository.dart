import "package:database/master/tables/bank_master.dart";
import "package:network/repository/models/result.dart";
import "../../data/model/add_bank_account_request_model.dart";

abstract class AddBankAccountRepository {
  Future<Result<dynamic>> submitAddAccount(
      {required AddBankAccountRequestModel requestModel});
  Future<BankMasterDB?> getBankInBankMasterDb(String searchString);
}
