import "package:equatable/equatable.dart";

class VerifyAccountStatusRequestEntity with EquatableMixin {
  VerifyAccountStatusRequestEntity({
    this.ifscCode,
    this.accountNumber,
    this.accountHolderName,
    this.type,
  });

  final String? accountNumber;
  final String? ifscCode;
  final String? accountHolderName;
  final String? type;

  @override
  List<Object?> get props => [accountNumber, ifscCode, accountHolderName, type];
}
