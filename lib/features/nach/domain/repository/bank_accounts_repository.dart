import "package:network/repository/models/result.dart";
import "../entities/select_bank_account_entity.dart";
import "../entities/verify_account_status_request_entity.dart";
import "../entities/verify_account_status_response_entity.dart";

abstract class BankAccountsRepository {
  Future<Result<SelectBankAccountListEntity>> fetchBankAccountsData(
      String hpaNumber);
  Future<Result<VerifyBankAccountStatusResponseEntity>> verifyBankAccountStatus(
      {required VerifyAccountStatusRequestEntity requestEntity});
}
