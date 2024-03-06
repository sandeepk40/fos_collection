import "package:equatable/equatable.dart";

class AddBankAccountEntity with EquatableMixin {
  AddBankAccountEntity(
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

  @override
  List<Object?> get props => [
        hpaNo,
        customerType,
        ifscCode,
        bankName,
        accountNumber,
        accountHolderName,
        accountType
      ];

  bool isAllInputValid() {
    if (hpaNo == null ||
        (hpaNo?.isEmpty ?? true) ||
        customerType == null ||
        (customerType?.isEmpty ?? true) ||
        ifscCode == null ||
        (ifscCode?.isEmpty ?? true) ||
        bankName == null ||
        (bankName?.isEmpty ?? true) ||
        accountNumber == null ||
        (accountNumber?.isEmpty ?? true) ||
        accountHolderName == null ||
        (accountHolderName?.isEmpty ?? true) ||
        accountType == null ||
        (accountType?.isEmpty ?? true)) {
      return false;
    } else {
      return true;
    }
  }
}
