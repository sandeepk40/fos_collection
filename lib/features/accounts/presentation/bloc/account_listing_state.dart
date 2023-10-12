part of 'account_listing_bloc.dart';

@immutable
abstract class AccountListingState {}

class AccountListingInitial extends AccountListingState {}

class AccountListingLoadingState extends AccountListingState {}

class AccountListingErrorState extends AccountListingState {
  final Failure failure;

  AccountListingErrorState(this.failure);
}

class AccountListingEmpty extends AccountListingState {}

class AccountListingLoadedState extends AccountListingState {
  final List<AccountListingEntity> listAccounts;
  final bool loadMore;

  AccountListingLoadedState(
      {required this.listAccounts,
      required this.loadMore});
}
