import "../../nach_constants.dart";

final class ACHMandateRequestModel {
  ACHMandateRequestModel();

  static Map<String, dynamic> toJson(
      {required String mobileNumber,
      required String loanAccountNumber,
      required String requestType,
      required String bankAccountNumber}) {
    Map<String, dynamic> requestData = {};
    requestData[NACHConstants.kMobileNumberKey] = mobileNumber;
    requestData[NACHConstants.kLoanAccountNumberKey] = loanAccountNumber;
    requestData[NACHConstants.kRequestTypeKey] = requestType;
    requestData[NACHConstants.kBankAccountNumberKey] = bankAccountNumber;
    return requestData;
  }
}
