class AddBankAccountRequestModel {
  AddBankAccountRequestModel(
      {this.hpaNo,
      this.customerType,
      this.ifscCode,
      this.bankName,
      this.accountNumber,
      this.accountHolderName,
      this.accountType});

  String? hpaNo;
  String? customerType;
  String? ifscCode;
  String? bankName;
  String? accountNumber;
  String? accountHolderName;
  String? accountType;

  String kHpaNoKey = "loanAccountNumber";
  String kCustomerTypeKey = "customerType";
  String kIfscCodeKey = "ifscCode";
  String kBankNameKey = "bankName";
  String kAccountNumberKey = "accountNumber";
  String kAccountHolderNameKey = "accountHolderName";
  String kAccountTypeKey = "accountType";

  Map<String, dynamic> toJson() {
    Map<String, dynamic> requestData = {};
    requestData[kHpaNoKey] = hpaNo;
    requestData[kCustomerTypeKey] = customerType;
    requestData[kIfscCodeKey] = ifscCode;
    requestData[kBankNameKey] = bankName;
    requestData[kAccountNumberKey] = accountNumber;
    requestData[kAccountHolderNameKey] = accountHolderName;
    requestData[kAccountTypeKey] = accountType;
    return requestData;
  }

  bool isSubmittable() {
    if (hpaNo == null ||
        customerType == null ||
        ifscCode == null ||
        bankName == null ||
        accountNumber == null ||
        accountHolderName == null ||
        accountType == null) {
      return false;
    } else {
      return true;
    }
  }
}
