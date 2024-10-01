import "../../domain/entities/verify_account_status_request_entity.dart";
import "../../nach_constants.dart";

final class VerifyAccountStatusRequestModel {
  VerifyAccountStatusRequestModel();

  static Map<String, dynamic> toJson(
      VerifyAccountStatusRequestEntity requestEntity) {
    Map<String, dynamic> requestData = {};
    requestData[NACHConstants.kIfscKey] = requestEntity.ifscCode;
    requestData[NACHConstants.kAccountNumberKey] = requestEntity.accountNumber;
    requestData[NACHConstants.kAccountHolderNameKey] =
        requestEntity.accountHolderName;
    requestData[NACHConstants.kTypeKey] = requestEntity.type;
    requestData[NACHConstants.kPennyDropLoanAccountNumber] =
        requestEntity.loanAccountNumber;
    return requestData;
  }
}
