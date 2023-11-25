part of "account_details_bloc.dart";

@immutable
abstract class AccountDetailsState extends Equatable {
  const AccountDetailsState();

  @override
  List<Object> get props => [];
}

class AccountDetailsInitialState extends AccountDetailsState {}

class AccountDetailsLoadingState extends AccountDetailsState {}
class AccountDetailsOnlineCallSuccessState extends AccountDetailsState {}
class AccountDetailsOnlineCallFailureState extends AccountDetailsState {}

class AccountDetailsFailedState extends AccountDetailsState {
  const AccountDetailsFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class AccountDetailsCompletedState extends AccountDetailsState {
  final AccountDetailsEntity accountDetailsEntity;

  @override
  List<Object> get props => [accountDetailsEntity];

  const AccountDetailsCompletedState({required this.accountDetailsEntity});
}
