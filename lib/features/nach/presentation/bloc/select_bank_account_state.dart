import "package:equatable/equatable.dart";

import "../../domain/entities/select_bank_account_entity.dart";

enum SelectBankAccountStatus {
  initial,
  success,
  loading,
  failure,
  showAddAccountBottomSheet,
  addBankAccountSuccess,
  addBankAccountFailure,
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
  final String bankName;
  final bool showIFSCConfirmButton;
  final bool isSubmittable;
  final bool showLoader;
  final Map<String, String>? borrowerCoBorrowersMap;
  final String hpaNumber;
  final bool isIndividual;

  const SelectBankAccountState(
      {this.status = SelectBankAccountStatus.none,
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
    bool? showIFSCConfirmButton,
    bool? isSubmittable,
    bool? showLoader,
    String? bankName,
    Map<String, String>? borrowerCoBorrowersMap,
    String? hpaNumber,
    bool? isIndividual,
    SelectBankAccountListEntity? selectBankAccountListEntity,
  }) {
    return SelectBankAccountState(
        errorMessage: errorMessage ?? this.errorMessage,
        accountNumberErrMessage:
            accountNumberErrMessage ?? this.accountNumberErrMessage,
        confirmAccountNumberErrMessage: confirmAccountNumberErrMessage ??
            this.confirmAccountNumberErrMessage,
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
      ];
}
