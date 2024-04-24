import "package:equatable/equatable.dart";

class SelectBankAccountListEntity with EquatableMixin {
  List<SelectBankAccountEntity> accountList;

  SelectBankAccountListEntity({required this.accountList});

  @override
  List<Object?> get props => [accountList];
}

class SelectBankAccountEntity with EquatableMixin {
  late String customerType;
  final String ifscCode;
  final String bankName;
  final String accountNumber;
  final String accountHolderName;
  final String accountType;
  final bool? isRegistered;
  final String accountStatus;
  final String nameMatchedPercent;
  final int bankAccountDetailsId;

  SelectBankAccountEntity(
      {required this.customerType,
      required this.ifscCode,
      required this.bankName,
      required this.accountNumber,
      required this.accountHolderName,
      required this.accountType,
      required this.isRegistered,
      required this.accountStatus,
      required this.nameMatchedPercent,
      required this.bankAccountDetailsId});

  @override
  List<Object?> get props => [
        customerType,
        ifscCode,
        bankName,
        accountNumber,
        accountHolderName,
        accountType,
        isRegistered,
        accountStatus,
        nameMatchedPercent,
        bankAccountDetailsId
      ];
}
