import "package:equatable/equatable.dart";

class AddBankAccountEntity with EquatableMixin {
  AddBankAccountEntity(
      {this.hpaNo,
      this.customerType,
      this.ifscCode,
      this.bankName,
      this.accountNumber,
      this.accountHolderName,
      this.accountType,
      this.bankAccountDetailsId});

  String? hpaNo;
  String? customerType;
  String? ifscCode;
  String? bankName;
  String? accountNumber;
  String? accountHolderName;
  String? accountType;
  int? bankAccountDetailsId;

  @override
  List<Object?> get props => [
        hpaNo,
        customerType,
        ifscCode,
        bankName,
        accountNumber,
        accountHolderName,
        accountType,
        bankAccountDetailsId,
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
