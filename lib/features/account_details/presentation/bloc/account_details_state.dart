part of 'account_details_bloc.dart';

@immutable
abstract class AccountDetailsState extends Equatable {
  const AccountDetailsState();

  @override
  List<Object> get props => [];
}

class AccountDetailsInitialState extends AccountDetailsState {}

class AccountDetailsLoadingState extends AccountDetailsState {}

class AccountDetailsFailedState extends AccountDetailsState {
  final Failure failure;

  const AccountDetailsFailedState(this.failure);
}

class AccountDetailsCompletedState extends AccountDetailsState {
  final AccountDetailsEntity accountDetailsEntity;

  @override
  List<Object> get props => [accountDetailsEntity];

  const AccountDetailsCompletedState({required this.accountDetailsEntity});
}
