import "package:equatable/equatable.dart";

class VerifyBankAccountStatusEntity with EquatableMixin {
  VerifyBankAccountStatusEntity(
      {this.statusAsPerSource, this.accountName, this.accountNumber});
  String? statusAsPerSource;
  String? accountNumber;
  String? accountName;

  @override
  List<Object?> get props => [statusAsPerSource, accountNumber, accountName];
}
