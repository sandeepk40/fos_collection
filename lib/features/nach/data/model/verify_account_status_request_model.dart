import "../../nach_constants.dart";

class VerifyAccountStatusRequestModel {
  VerifyAccountStatusRequestModel({
    this.ifscCode,
    this.accountNumber,
    this.accountHolderName,
    this.accountType,
  });

  String? accountNumber;
  String? ifscCode;
  String? accountHolderName;
  String? accountType;

  Map<String, dynamic> toJson() {
    Map<String, dynamic> requestData = {};
    requestData[NACHConstants.kIfscKey] = ifscCode;
    requestData[NACHConstants.kAccountNumberKey] = accountNumber;
    requestData[NACHConstants.kAccountHolderNameKey] = accountHolderName;
    requestData[NACHConstants.kAccountTypeKey] = accountType;
    return requestData;
  }
}
