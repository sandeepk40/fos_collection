import "package:network/repository/models/result.dart";
import "../../data/model/get_bank_accounts_request_model.dart";
import "../entities/select_bank_account_entity.dart";

abstract class BankAccountsRepository {
  Future<Result<SelectBankAccountListEntity>> fetchBankAccountsData(
      GetBankAccountsRequestModel requestModel);
}
