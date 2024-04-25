import "package:equatable/equatable.dart";

class LoanBankAccountEntity extends Equatable {
  int? loanBankAccountDetailsId;
  String? loanAccountNumber;
  String? accountHolderName;
  String? bankAccountNumber;
  String? bankAccountType;
  String? bankAccountName;
  String? customerType;
  String? ifscCode;
  String? bankAccountStatus;
  String? nachStatus;
  LoanBankAccountEntity({
    this.loanBankAccountDetailsId,
    this.loanAccountNumber,
    this.accountHolderName,
    this.bankAccountNumber,
    this.bankAccountType,
    this.bankAccountName,
    this.customerType,
    this.ifscCode,
    this.bankAccountStatus,
    this.nachStatus,
  });

  LoanBankAccountEntity copyWith({
    int? loanBankAccountDetailsId,
    String? loanAccountNumber,
    String? accountHolderName,
    String? bankAccountNumber,
    String? bankAccountType,
    String? bankAccountName,
    String? customerType,
    String? ifscCode,
    String? bankAccountStatus,
    String? nachStatus,
  }) {
    return LoanBankAccountEntity(
      loanBankAccountDetailsId:
          loanBankAccountDetailsId ?? this.loanBankAccountDetailsId,
      loanAccountNumber: loanAccountNumber ?? this.loanAccountNumber,
      accountHolderName: accountHolderName ?? this.accountHolderName,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
      bankAccountType: bankAccountType ?? this.bankAccountType,
      bankAccountName: bankAccountName ?? this.bankAccountName,
      customerType: customerType ?? this.customerType,
      ifscCode: ifscCode ?? this.ifscCode,
      bankAccountStatus: bankAccountStatus ?? this.bankAccountStatus,
      nachStatus: nachStatus ?? this.nachStatus,
    );
  }

  @override
  List<Object?> get props => [
        loanBankAccountDetailsId,
        loanAccountNumber,
        accountHolderName,
        bankAccountNumber,
        bankAccountType,
        bankAccountName,
        customerType,
        ifscCode,
        bankAccountStatus,
        nachStatus
      ];
}
