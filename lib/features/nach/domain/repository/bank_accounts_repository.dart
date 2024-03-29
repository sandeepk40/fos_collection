import "package:network/repository/models/result.dart";
import "../entities/select_bank_account_entity.dart";

abstract class BankAccountsRepository {
  Future<Result<SelectBankAccountListEntity>> fetchBankAccountsData(
      String hpaNumber);
}
