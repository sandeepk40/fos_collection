import "package:equatable/equatable.dart";

import '../../domain/entities/select_bank_account_entity.dart';

enum SelectBankAccountStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class SelectBankAccountState extends Equatable {
  final SelectBankAccountStatus status;
  final String errorMessage;
  final String selectedAccount;
  final SelectBankAccountListEntity? selectBankAccountListEntity;

  const SelectBankAccountState(
      {this.status = SelectBankAccountStatus.none,
      this.errorMessage = "",
      this.selectedAccount = "",
      this.selectBankAccountListEntity});

  SelectBankAccountState copyWith({
    String? errorMessage,
    SelectBankAccountStatus? status,
    String? selectedAccount,
    SelectBankAccountListEntity? selectBankAccountListEntity,
  }) {
    return SelectBankAccountState(
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        selectedAccount: selectedAccount ?? this.selectedAccount,
        selectBankAccountListEntity:
            selectBankAccountListEntity ?? this.selectBankAccountListEntity);
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        errorMessage,
        selectedAccount,
        selectBankAccountListEntity,
      ];
}
