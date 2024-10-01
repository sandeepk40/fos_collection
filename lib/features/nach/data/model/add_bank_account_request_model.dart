import "../../domain/entities/add_bank_account_entity.dart";
import "../../nach_constants.dart";

final class AddBankAccountRequestModel {
  AddBankAccountRequestModel();

  static Map<String, dynamic> toJson(
      AddBankAccountEntity addBankAccountEntity) {
    Map<String, dynamic> requestData = {};
    requestData[NACHConstants.kHpaNoKey] = addBankAccountEntity.hpaNo;
    requestData[NACHConstants.kCustomerTypeKey] =
        addBankAccountEntity.customerType;
    requestData[NACHConstants.kIfscCodeKey] = addBankAccountEntity.ifscCode;
    requestData[NACHConstants.kBankNameKey] = addBankAccountEntity.bankName;
    requestData[NACHConstants.kAccountNumberKey] =
        addBankAccountEntity.accountNumber;
    requestData[NACHConstants.kAccountHolderNameKey] =
        addBankAccountEntity.accountHolderName;
    requestData[NACHConstants.kAccountTypeKey] =
        addBankAccountEntity.accountType;
    if (addBankAccountEntity.bankAccountDetailsId != null &&
        addBankAccountEntity.bankAccountDetailsId != 0) {
      requestData[NACHConstants.kBankAccountDetailsIdKey] =
          addBankAccountEntity.bankAccountDetailsId;
    }
    return requestData;
  }
}
