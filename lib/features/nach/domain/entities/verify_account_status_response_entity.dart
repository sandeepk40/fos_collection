import "package:equatable/equatable.dart";

class VerifyBankAccountStatusResponseEntity with EquatableMixin {
  VerifyBankAccountStatusResponseEntity(
      {this.statusAsPerSource, this.accountName, this.accountNumber});
  String? statusAsPerSource;
  String? accountNumber;
  String? accountName;
  double? score;
  bool? result;

  @override
  List<Object?> get props =>
      [statusAsPerSource, accountNumber, accountName, score, result];
}
