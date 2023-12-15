part of "account_details_bloc.dart";

@immutable
abstract class AccountDetailsState extends Equatable {
  const AccountDetailsState();

  @override
  List<Object> get props => [];
}

class AccountDetailsInitialState extends AccountDetailsState {}

class AccountDetailsLoadingState extends AccountDetailsState {}

class AccountDetailsOnlineCallSuccessState extends AccountDetailsState {
  final OnlineCallResponseModel onlineCallResponseModel;

  @override
  List<Object> get props => [onlineCallResponseModel];

  const AccountDetailsOnlineCallSuccessState(
      {required this.onlineCallResponseModel});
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

  @override
  List<Object> get props => [accountDetailsEntity];

  const AccountDetailsCompletedState({required this.accountDetailsEntity});
}
