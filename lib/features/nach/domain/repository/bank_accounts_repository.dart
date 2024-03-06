import "package:network/repository/models/result.dart";
import "../../data/model/verify_account_status_request_model.dart";
import "../entities/select_bank_account_entity.dart";
import "../entities/verify_account_status_entity.dart";

abstract class BankAccountsRepository {
  Future<Result<SelectBankAccountListEntity>> fetchBankAccountsData(
      String hpaNumber);
  Future<Result<VerifyBankAccountStatusEntity>> verifyBankAccountStatus(
      {required VerifyAccountStatusRequestModel
          verifyAccountStatusRequestModel});
}
