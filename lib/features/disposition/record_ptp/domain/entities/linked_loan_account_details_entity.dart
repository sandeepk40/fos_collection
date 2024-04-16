import "package:equatable/equatable.dart";

class LinkedLoanAccountDetailsEntity extends Equatable {
  LinkedLoanAccountDetailsEntity(
      {this.linkedLoanCount, this.linkedLoanAccounts});
  int? linkedLoanCount;
  List<LinkedLoanAccountsEntity>? linkedLoanAccounts;

  @override
  List<Object?> get props => [linkedLoanCount, linkedLoanAccounts];
}

class LinkedLoanAccountsEntity extends Equatable {
  LinkedLoanAccountsEntity({
    this.loanAccountNumber,
    this.userId,
  });
  String? loanAccountNumber;
  String? userId;

  @override
  List<Object?> get props => [loanAccountNumber, userId];
}
