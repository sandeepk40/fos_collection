part of "account_details_bloc.dart";

enum AccountDetailStatus {
  initial,
  loading,
  callInProgress,
  callStarted,
  callCompleted,
  callStatusFailure,
  wrongContactNumber,
  noContactFound,
  cloudTelephonyCallStarted,
  cloudTelephonyCallFailed,
  accountDetailsSuccess,
  accountDetailsFailure,
  contactNumberBottomSheet,
  resendReceiptLoading,
  resendReceiptSuccess,
  printReceipt,
  resendReceiptFailure,
  showBottomSheet,
  onlineCallSuccess,
  onlineCallFailure,
  none,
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

class AccountDetailsDataState extends Equatable {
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
      this.listContactNumberEntity = const [],
      this.errorMessage,
      this.callStatusEntity});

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

  final List<ContactNumberEntity> listContactNumberEntity;

  final String? errorMessage;
  final CallStatusEntity? callStatusEntity;

  AccountDetailsDataState copyWith(
      {String? callerId,
      AccountDetailStatus? status,
      String? hpaNumber,
      Key? key,
      bool? hasMultipleContactNumbers,
      List<ContactNumberEntity>? contactNumberListEntity,
      AccountDetailsEntity? accountDetailsEntity,
      AccountDetailsAlert? accountDetailsAlert,
      PaymentReceiptEntity? receiptEntity,
      String? customerNumber,
      ContactActionItemType? actionType,
      List<ContactNumberEntity>? listContactNumberEntity,
      String? errorMessage,
      CallStatusEntity? callStatusEntity}) {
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
      listContactNumberEntity:
          listContactNumberEntity ?? this.listContactNumberEntity,
      errorMessage: errorMessage ?? this.errorMessage,
      callStatusEntity: callStatusEntity ?? this.callStatusEntity,
    );
  }

  @override
  List<Object?> get props => [
        callerId,
        status,
        hpaNumber,
        key,
        hasMultipleContactNumbers,
        contactNumberListEntity,
        accountDetailsEntity,
        accountDetailsAlert,
        receiptEntity,
        customerNumber,
        actionType,
        listContactNumberEntity,
        errorMessage,
        callStatusEntity
      ];
}
