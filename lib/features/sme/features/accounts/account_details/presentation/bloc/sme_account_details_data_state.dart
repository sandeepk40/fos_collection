part of "sme_account_details_bloc.dart";

enum AccountDetailStatus {
  initial,
  loading,
  accountDetailsSuccess,
  accountDetailsFailure,
  contactNumberBottomSheet,
  resendReceiptLoading,
  printReceiptLoading,
  printReceiptSuccess,
  resendReceiptSuccess,
  printReceipt,
  resendReceiptFailure,
  showBottomSheet,
  selectedCustomerNumber,
  latLongLoading,
  latLongSuccess,
  latLongFailure,
  none,
  launchApplicationForContact,
  noMobileNumberFound,
  legalHistoryLoading,
  legalHistorySuccess,
  legalHistoryFailure,
  getStatCardLoading,
  getStatCardSuccess,
  getStatCardFailure,
  pennyDropDialogLoading,
  pennyDropNameMatchSuccess,
  pennyDropFailure,
  alertExpansionCollapse
}

enum AccountDetailsListener {
  lowBatteryLevelWarning,
  lowBatteryLevelDanger,
}

class AccountDetailsAlert extends Equatable {
  final AppAsset? image;
  final String title;
  final String description;
  final bool isPopToPrevious;

  const AccountDetailsAlert({
    required this.image,
    required this.title,
    required this.description,
    this.isPopToPrevious = true,
  });

  AccountDetailsAlert copyWith() {
    return AccountDetailsAlert(
      image: image,
      title: title,
      description: description,
      isPopToPrevious: isPopToPrevious,
    );
  }

  @override
  List<Object?> get props => [image, title, description, isPopToPrevious];
}

final class AccountDetailsDataState extends Equatable {
  AccountDetailsDataState({
    this.callerId,
    this.status = AccountDetailStatus.none,
    this.hpaNumber,
    this.key,
    this.hasMultipleContactNumbers = false,
    this.accountDetailsEntity,
    this.receiptEntity,
  });

  final String? callerId;
  final AccountDetailStatus? status;
  final String? hpaNumber;
  final Key? key;
  final bool? hasMultipleContactNumbers;

  final AccountDetailsEntity? accountDetailsEntity;
  final PaymentReceiptEntity? receiptEntity;

  AccountDetailsDataState copyWith({
    String? callerId,
    AccountDetailStatus? status,
    String? hpaNumber,
    Key? key,
    bool? hasMultipleContactNumbers,
    bool? isAddContact,
    bool? isAddAddress,
    AccountDetailsEntity? accountDetailsEntity,
    AccountDetailsAlert? accountDetailsAlert,
    PaymentReceiptEntity? receiptEntity,
    String? customerNumber,
    ContactActionItemType? actionType,
    String? errorMessage,
    int? stateCounter,
    double? latitude,
    double? longitude,
    bool? isPrinterConnected,
    List<Uint8List>? legalHistoryDocs,
    List<Uint8List>? legalHistoryPDFDocs,
    String? docSubType,
    FileType? docType,
    String? statCardData,
    String? fileName,
    int? tryAgainButtonCount,
    bool? isAlertListExpanded,
    AccountDetailsListener? accountDetailsListener,
  }) {
    return AccountDetailsDataState(
      callerId: callerId ?? this.callerId,
      status: status ?? this.status,
      hpaNumber: hpaNumber ?? this.hpaNumber,
      key: key ?? this.key,
      hasMultipleContactNumbers:
          hasMultipleContactNumbers ?? this.hasMultipleContactNumbers,
      accountDetailsEntity: accountDetailsEntity ?? this.accountDetailsEntity,
      receiptEntity: receiptEntity ?? this.receiptEntity,
    );
  }

  @override
  List<Object?> get props => [
        callerId,
        status,
        hpaNumber,
        hasMultipleContactNumbers,
        accountDetailsEntity,
        receiptEntity,
      ];
}
