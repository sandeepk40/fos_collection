/*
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
  contactNumberBottomSheet,
  resendReceiptLoading,
  resendReceiptSuccess,
  printReceipt,
  resendReceiptFailure,
  none,
}

@immutable
abstract class AccountDetailsState extends Equatable {
  const AccountDetailsState();

  @override
  List<Object?> get props => [];
}

class AccountDetailsInitialState extends AccountDetailsState {}

class AccountDetailsLoadingState extends AccountDetailsState {}

class AccountDetailsOnlineCallSuccessState extends AccountDetailsState {
  final CallStatusEntity callStatusEntity;

  @override
  List<Object> get props => [callStatusEntity];

  const AccountDetailsOnlineCallSuccessState(
      {required this.callStatusEntity});
}

class AccountDetailsOnlineCallFailureState extends AccountDetailsState {
  const AccountDetailsOnlineCallFailureState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class NoContactDetailFoundState extends AccountDetailsState {
  const NoContactDetailFoundState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class AccountDetailsFailedState extends AccountDetailsState {
  const AccountDetailsFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class ShowBottomSheet extends AccountDetailsState {
  const ShowBottomSheet(
      this.actionType, this.accountDetailsEntity, this.listContactNumberEntity);
  final ContactActionItemType? actionType;
  final AccountDetailsEntity? accountDetailsEntity;
  final List<ContactNumberEntity> listContactNumberEntity;

  @override
  List<Object> get props => [];
}

class ShowWrongContactBottomSheet extends AccountDetailsState {
  const ShowWrongContactBottomSheet(this.showBottomSheet, this.contactNumber);

  final bool showBottomSheet;
  final String? contactNumber;

  @override
  List<Object> get props => [showBottomSheet];
}

class SelectedCustomerNumber extends AccountDetailsState {
  const SelectedCustomerNumber(this.customerNumber, this.actionType);

  final String customerNumber;
  final ContactActionItemType? actionType;

  @override
  List<Object> get props => [customerNumber];
}

class AccountDetailsCompletedState extends AccountDetailsState {
  final AccountDetailsEntity accountDetailsEntity;
  final AccountDetailStatus status;
  final AccountDetailsAlert? accountDetailsAlert;
  final PaymentReceiptEntity? receiptEntity;
  @override
  List<Object?> get props => [accountDetailsEntity,status,accountDetailsAlert,receiptEntity];

  const AccountDetailsCompletedState({required this.accountDetailsEntity,this.status = AccountDetailStatus.none,this.accountDetailsAlert, this.receiptEntity});
}

class AccountDetailsAlert  extends Equatable{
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
  List<Object?> get props => [image,title,description,isPopToPrevious];
}

class AccountDetailsViewState extends AccountDetailsState {
  const AccountDetailsViewState(
      {required this.callerId,
      this.status = AccountDetailStatus.none,
      this.hpaNumber = "",
      this.key,
      this.contactNumberListEntity = const [],
      this.hasMultipleContactNumbers = false});
  final String? callerId;
  final AccountDetailStatus? status;
  final String? hpaNumber;
  final Key? key;
  final bool? hasMultipleContactNumbers;
  final List<ContactNumberEntity> contactNumberListEntity;

  // AccountDetailsViewState copyWith(
  //     {AccountDetailStatus? status,
  //     String? callerId,
  //     String? hpaNumber,
  //     bool? hasMultipleContactNumbers,
  //     List<ContactNumberEntity>? contactNumberListEntity,
  //     Key? key}) {
  //   return AccountDetailsViewState(
  //       status: status ?? this.status,
  //       callerId: callerId ?? this.callerId,
  //       hpaNumber: hpaNumber ?? this.hpaNumber,
  //       hasMultipleContactNumbers:
  //           hasMultipleContactNumbers ?? this.hasMultipleContactNumbers,
  //       contactNumberListEntity:
  //           contactNumberListEntity ?? this.contactNumberListEntity,
  //       key: key ?? this.key);
  // }
  //TODO:- Fix it
  @override
  List<Object> get props => [];
}

class AccountDetailsDataState extends Equatable {
  const AccountDetailsDataState({
    required this.hpaNumber,
    this.key,
    this.status = AccountDetailStatus.none,
    this.contactNumberListEntity = const [],
    this.hasMultipleContactNumbers = false,
    this.accountDetailsEntity,
    this.actionType,
    this.floatingActionButton = false,
    this.errorMsg = "",
    this.selectedContactNumber = "",
    this.onlineCallResponseModel,
    //
    this.callerId = "",
  });
  final String hpaNumber;
  final AccountDetailStatus? status;
  final Key? key;
  final bool? hasMultipleContactNumbers;
  final List<ContactNumberEntity>? contactNumberListEntity;
  final ContactActionItemType? actionType;
  final AccountDetailsEntity? accountDetailsEntity;
  final bool? floatingActionButton;
  final String? errorMsg;
  final String? selectedContactNumber;
  final String? callerId;
  final OnlineCallResponseModel? onlineCallResponseModel;

  AccountDetailsDataState copyWith({
    String? hpaNumber,
    AccountDetailStatus? status,
    Key? key,
    bool? hasMultipleContactNumbers,
    List<ContactNumberEntity>? contactNumberListEntity,
    ContactActionItemType? actionType,
    AccountDetailsEntity? accountDetailsEntity,
    bool? floatingActionButton,
    String? errorMsg,
    String? selectedContactNumber,
    OnlineCallResponseModel? onlineCallResponseModel,
  }) {
    return AccountDetailsDataState(
      hpaNumber: hpaNumber ?? this.hpaNumber,
      status: status ?? this.status,
      key: key ?? this.key,
      hasMultipleContactNumbers:
          hasMultipleContactNumbers ?? this.hasMultipleContactNumbers,
      contactNumberListEntity:
          contactNumberListEntity ?? this.contactNumberListEntity,
      accountDetailsEntity: accountDetailsEntity ?? this.accountDetailsEntity,
      actionType: actionType ?? this.actionType,
      floatingActionButton: floatingActionButton ?? this.floatingActionButton,
      errorMsg: errorMsg ?? this.errorMsg,
      selectedContactNumber:
          selectedContactNumber ?? this.selectedContactNumber,
      onlineCallResponseModel:
          onlineCallResponseModel ?? this.onlineCallResponseModel,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        hpaNumber,
        status,
        key,
        hasMultipleContactNumbers,
        contactNumberListEntity,
        callerId,
        accountDetailsEntity,
        actionType,
        floatingActionButton,
        errorMsg,
        selectedContactNumber,
        onlineCallResponseModel,
      ];
}
*/
