part of "account_details_bloc.dart";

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
  AccountDetailsDataState(
      {this.callerId,
      this.status = AccountDetailStatus.none,
      this.hpaNumber,
      this.key,
      this.hasMultipleContactNumbers = false,
      this.contactNumberListEntity = const [],
      this.accountDetailsEntity,
      this.accountDetailsAlert,
      this.receiptEntity,
      this.customerNumber,
      this.actionType,
      this.errorMessage,
      this.callStatusEntity,
      this.stateCounter = 0,
      this.latitude,
      this.longitude,
      this.isPrinterConnected = false,
      this.legalHistoryDocs = const [],
      this.legalHistoryPDFDocs = const [],
      this.docSubType,
      this.docType,
      this.fileName,
      this.statCardData,
      this.tryAgainButtonCount = 0,
      this.nameMatchResponseEntity,
      this.alerts,
      this.isAlertListExpanded,
      this.accountDetailsListener,
      this.isAddContact,
      this.isAddAddress});

  final String? callerId;
  final AccountDetailStatus? status;
  final String? hpaNumber;
  final Key? key;
  final bool? hasMultipleContactNumbers;
  final List<ContactNumberEntity> contactNumberListEntity;

  final AccountDetailsEntity? accountDetailsEntity;
  final AccountDetailsAlert? accountDetailsAlert;
  final PaymentReceiptEntity? receiptEntity;

  final String? customerNumber;
  final ContactActionItemType? actionType;

  final String? errorMessage;
  final CallStatusEntity? callStatusEntity;
  final int stateCounter;
  bool? isPrinterConnected;
  bool? isAddContact;
  bool? isAddAddress;

  final double? latitude;
  final double? longitude;

  final List<Uint8List> legalHistoryDocs;
  final List<Uint8List> legalHistoryPDFDocs;
  final String? docSubType;
  final FileType? docType;
  final String? statCardData;
  final String? fileName;
  int tryAgainButtonCount;
  final VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity;
  final List<AccountDetailsAlertEntity>? alerts;
  final bool? isAlertListExpanded;
  final AccountDetailsListener? accountDetailsListener;

  AccountDetailsDataState copyWith({
    String? callerId,
    AccountDetailStatus? status,
    String? hpaNumber,
    Key? key,
    bool? hasMultipleContactNumbers,
    bool? isAddContact,
    bool? isAddAddress,
    List<ContactNumberEntity>? contactNumberListEntity,
    AccountDetailsEntity? accountDetailsEntity,
    AccountDetailsAlert? accountDetailsAlert,
    PaymentReceiptEntity? receiptEntity,
    String? customerNumber,
    ContactActionItemType? actionType,
    List<ContactNumberEntity>? listContactNumberEntity,
    String? errorMessage,
    CallStatusEntity? callStatusEntity,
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
    VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity,
    List<AccountDetailsAlertEntity>? alerts,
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
        contactNumberListEntity:
            contactNumberListEntity ?? this.contactNumberListEntity,
        accountDetailsEntity: accountDetailsEntity ?? this.accountDetailsEntity,
        accountDetailsAlert: accountDetailsAlert ?? this.accountDetailsAlert,
        receiptEntity: receiptEntity ?? this.receiptEntity,
        customerNumber: customerNumber ?? this.customerNumber,
        actionType: actionType ?? this.actionType,
        errorMessage: errorMessage ?? this.errorMessage,
        callStatusEntity: callStatusEntity ?? this.callStatusEntity,
        stateCounter: stateCounter ?? this.stateCounter,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        isPrinterConnected: isPrinterConnected ?? this.isPrinterConnected,
        legalHistoryDocs: legalHistoryDocs ?? this.legalHistoryDocs,
        legalHistoryPDFDocs: legalHistoryPDFDocs ?? this.legalHistoryPDFDocs,
        docSubType: docSubType ?? this.docSubType,
        docType: docType ?? this.docType,
        statCardData: statCardData ?? this.statCardData,
        fileName: fileName ?? this.fileName,
        tryAgainButtonCount: tryAgainButtonCount ?? this.tryAgainButtonCount,
        nameMatchResponseEntity:
            nameMatchResponseEntity ?? this.nameMatchResponseEntity,
        alerts: alerts ?? this.alerts,
        isAlertListExpanded: isAlertListExpanded ?? this.isAlertListExpanded,
        accountDetailsListener: accountDetailsListener ?? null,
        isAddContact: isAddContact ?? this.isAddContact,
        isAddAddress: isAddAddress ?? this.isAddAddress);
  }

  @override
  List<Object?> get props => [
        callerId,
        status,
        hpaNumber,
        hasMultipleContactNumbers,
        contactNumberListEntity,
        accountDetailsEntity,
        accountDetailsAlert,
        receiptEntity,
        customerNumber,
        actionType,
        errorMessage,
        callStatusEntity,
        stateCounter,
        latitude,
        longitude,
        isAddAddress,
        isAddContact,
        isPrinterConnected,
        legalHistoryDocs,
        legalHistoryPDFDocs,
        docSubType,
        tryAgainButtonCount,
        nameMatchResponseEntity,
        docSubType,
        alerts,
        isAlertListExpanded,
        accountDetailsListener
      ];
}
