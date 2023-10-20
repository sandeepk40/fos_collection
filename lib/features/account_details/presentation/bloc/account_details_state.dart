part of 'account_details_bloc.dart';

@immutable
abstract class AccountDetailsState {}

class AccountDetailsInitial extends AccountDetailsState {}

class AccountDetailsLoadingState extends AccountDetailsState {}

class AccountDetailsErrorState extends AccountDetailsState {
  final Failure failure;

  AccountDetailsErrorState(this.failure);
}

class AccountDetailsLoadedState extends AccountDetailsState {
  AccountDetailsLoadedState();
}
