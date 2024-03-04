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

  String kAccountNumberKey = "accountNumber";
  String kIfscCodeKey = "ifsc";
  String kAccountHolderNameKey = "accountHolderName";
  String kAccountTypeKey = "nameMatchType";

  Map<String, dynamic> toJson() {
    Map<String, dynamic> requestData = {};
    requestData[kIfscCodeKey] = ifscCode;
    requestData[kAccountNumberKey] = accountNumber;
    requestData[kAccountHolderNameKey] = accountHolderName;
    requestData[kAccountTypeKey] = accountType;
    return requestData;
  }
}
