import "package:equatable/equatable.dart";

class SelectBankAccountListEntity with EquatableMixin {
  List<SelectBankAccountEntity>? accountList;

  SelectBankAccountListEntity({this.accountList}) {
    accountList = getBankAccounts();
  }

  List<SelectBankAccountEntity> getBankAccounts() {
    return [
      SelectBankAccountEntity(
          accountHolderName: "Gopinath",
          accountNumber: "1233455667",
          typeOfCustomer: "Borrower",
          bankName: "HDFC",
          accountStatus: "Active"),
      SelectBankAccountEntity(
          accountHolderName: "Bala",
          accountNumber: "123345534",
          typeOfCustomer: "CO-Borrower",
          bankName: "SBI",
          accountStatus: "InActive"),
    ];
  }

  @override
  List<Object?> get props => [accountList];
}

class SelectBankAccountEntity with EquatableMixin {
  final String accountHolderName;
  final String typeOfCustomer;
  final String bankName;
  final String accountNumber;
  final String accountStatus;

  SelectBankAccountEntity(
      {required this.accountHolderName,
      required this.typeOfCustomer,
      required this.bankName,
      required this.accountNumber,
      required this.accountStatus});

  @override
  List<Object?> get props => [
        accountHolderName,
        typeOfCustomer,
        bankName,
        accountNumber,
        accountStatus
      ];
}
