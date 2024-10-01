import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";

import "../../domain/entities/select_bank_account_entity.dart";
import "../../domain/entities/verify_account_status_response_entity.dart";

enum SelectBankAccountStatus {
  initial,
  success,
  loading,
  pennyDropDialogLoading,
  failure,
  participateBankListSuccess,
  showAddAccountBottomSheet,
  editBankAccount,
  addBankAccountSuccess,
  addBankAccountFailure,
  pennyDropNameMatchSuccess,
  pennyDropAlreadyCompleted,
  pennyDropFailure,
  participateBankListLoading,
  participateBankListFailure,
  none,
}

final class SelectBankAccountState extends Equatable {
  final Key? key;
  final SelectBankAccountStatus status;
  final String errorMessage;
  final String selectedAccount;
  final String accountName;
  final String customerType;
  final String accountType;
  final SelectBankAccountListEntity? selectBankAccountListEntity;
  final int selectAccountIndex;
  final String accountNumberErrMessage;
  final String confirmAccountNumberErrMessage;
  final String ifscCodeErrMessage;
  final String bankName;
  final bool showIFSCConfirmButton;
  final bool isSubmittable;
  final bool showLoader;
  final Map<String, String>? borrowerCoBorrowersMap;
  final String hpaNumber;
  final bool isIndividual;
  final VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity;
  int tryAgainButtonCount;

  SelectBankAccountState({
    this.status = SelectBankAccountStatus.none,
    this.errorMessage = "",
    this.accountNumberErrMessage = "",
    this.confirmAccountNumberErrMessage = "",
    this.ifscCodeErrMessage = "",
    this.selectedAccount = "",
    this.accountName = "",
    this.customerType = "",
    this.bankName = "",
    this.showIFSCConfirmButton = false,
    this.isSubmittable = false,
    this.showLoader = false,
    this.borrowerCoBorrowersMap,
    this.hpaNumber = "",
    this.isIndividual = false,
    this.selectAccountIndex = -1,
    this.nameMatchResponseEntity,
    this.selectBankAccountListEntity,
    this.tryAgainButtonCount = 0,
    this.accountType = "",
    this.key,
  });

  SelectBankAccountState copyWith({
    Key? key,
    String? errorMessage,
    String? accountNumberErrMessage,
    String? confirmAccountNumberErrMessage,
    String? ifscCodeErrMessage,
    SelectBankAccountStatus? status,
    String? selectedAccount,
    String? accountName,
    String? customerType,
    bool? showIFSCConfirmButton,
    bool? isSubmittable,
    bool? showLoader,
    String? bankName,
    Map<String, String>? borrowerCoBorrowersMap,
    String? hpaNumber,
    bool? isIndividual,
    int? selectAccountIndex,
    VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity,
    SelectBankAccountListEntity? selectBankAccountListEntity,
    int? tryAgainButtonCount,
    String? accountType,
  }) {
    return SelectBankAccountState(
      key: key ?? this.key,
      errorMessage: errorMessage ?? this.errorMessage,
      accountNumberErrMessage:
          accountNumberErrMessage ?? this.accountNumberErrMessage,
      confirmAccountNumberErrMessage:
          confirmAccountNumberErrMessage ?? this.confirmAccountNumberErrMessage,
      ifscCodeErrMessage: ifscCodeErrMessage ?? this.ifscCodeErrMessage,
      showIFSCConfirmButton:
          showIFSCConfirmButton ?? this.showIFSCConfirmButton,
      isSubmittable: isSubmittable ?? this.isSubmittable,
      showLoader: showLoader ?? this.showLoader,
      bankName: bankName ?? this.bankName,
      hpaNumber: hpaNumber ?? this.hpaNumber,
      borrowerCoBorrowersMap:
          borrowerCoBorrowersMap ?? this.borrowerCoBorrowersMap,
      status: status ?? this.status,
      selectedAccount: selectedAccount ?? this.selectedAccount,
      accountName: accountName ?? this.accountName,
      customerType: customerType ?? this.customerType,
      isIndividual: isIndividual ?? this.isIndividual,
      selectAccountIndex: selectAccountIndex ?? this.selectAccountIndex,
      nameMatchResponseEntity:
          nameMatchResponseEntity ?? this.nameMatchResponseEntity,
      selectBankAccountListEntity:
          selectBankAccountListEntity ?? this.selectBankAccountListEntity,
      tryAgainButtonCount: tryAgainButtonCount ?? this.tryAgainButtonCount,
      accountType: accountType ?? this.accountType,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        errorMessage,
        accountNumberErrMessage,
        confirmAccountNumberErrMessage,
        ifscCodeErrMessage,
        showIFSCConfirmButton,
        isSubmittable,
        showLoader,
        bankName,
        hpaNumber,
        borrowerCoBorrowersMap,
        errorMessage,
        selectedAccount,
        accountName,
        customerType,
        selectBankAccountListEntity,
        isIndividual,
        selectAccountIndex,
        nameMatchResponseEntity,
        tryAgainButtonCount,
        accountType,
        key,
      ];
}
