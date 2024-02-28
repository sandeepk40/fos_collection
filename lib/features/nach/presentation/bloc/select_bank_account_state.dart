import "package:equatable/equatable.dart";

import "../../domain/entities/select_bank_account_entity.dart";

enum SelectBankAccountStatus {
  initial,
  success,
  loading,
  failure,
  bottomSheetStatus,
  none,
}

class SelectBankAccountState extends Equatable {
  final SelectBankAccountStatus status;
  final String errorMessage;
  final String selectedAccount;
  final String accountName;
  final String customerType;
  final SelectBankAccountListEntity? selectBankAccountListEntity;

  const SelectBankAccountState(
      {this.status = SelectBankAccountStatus.none,
      this.errorMessage = "",
      this.selectedAccount = "",
      this.accountName = "",
      this.customerType = "",
      this.selectBankAccountListEntity});

  SelectBankAccountState copyWith({
    String? errorMessage,
    SelectBankAccountStatus? status,
    String? selectedAccount,
    String? accountName,
    String? customerType,
    SelectBankAccountListEntity? selectBankAccountListEntity,
  }) {
    return SelectBankAccountState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        selectedAccount: selectedAccount ?? this.selectedAccount,
        accountName: accountName ?? this.accountName,
        customerType: customerType ?? this.customerType,
        selectBankAccountListEntity:
            selectBankAccountListEntity ?? this.selectBankAccountListEntity);
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        errorMessage,
        selectedAccount,
        accountName,
        customerType,
        selectBankAccountListEntity,
      ];
}
