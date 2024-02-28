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
  final String accountNumberErrMessage;
  final String confirmAccountNumberErrMessage;
  final String ifscCodeErrMessage;

  const SelectBankAccountState(
      {this.status = SelectBankAccountStatus.none,
      this.errorMessage = "",
      this.accountNumberErrMessage = "",
      this.confirmAccountNumberErrMessage = "",
      this.ifscCodeErrMessage = "",
      this.selectedAccount = "",
      this.accountName = "",
      this.customerType = "",
      this.selectBankAccountListEntity});

  SelectBankAccountState copyWith({
    String? errorMessage,
    String? accountNumberErrMessage,
    String? confirmAccountNumberErrMessage,
    String? ifscCodeErrMessage,
    SelectBankAccountStatus? status,
    String? selectedAccount,
    String? accountName,
    String? customerType,
    SelectBankAccountListEntity? selectBankAccountListEntity,
  }) {
    return SelectBankAccountState(
        errorMessage: errorMessage ?? this.errorMessage,
        accountNumberErrMessage:
            accountNumberErrMessage ?? this.accountNumberErrMessage,
        confirmAccountNumberErrMessage: confirmAccountNumberErrMessage ??
            this.confirmAccountNumberErrMessage,
        ifscCodeErrMessage: ifscCodeErrMessage ?? this.ifscCodeErrMessage,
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
        accountNumberErrMessage,
        confirmAccountNumberErrMessage,
        ifscCodeErrMessage,
        errorMessage,
        selectedAccount,
        accountName,
        customerType,
        selectBankAccountListEntity,
      ];
}
