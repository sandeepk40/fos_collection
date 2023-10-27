part of 'allocated_accounts_bloc.dart';

abstract class AllocatedAccountsState extends Equatable {
  const AllocatedAccountsState();

  @override
  List<Object> get props => [];
}

class AllocatedAccountsInitialState extends AllocatedAccountsState {}

class AccountListingErrorState extends AllocatedAccountsState {
  const AccountListingErrorState(this.failure);

  final CollectionException failure;

  @override
  List<Object> get props => [failure];
}

class AllocatedAccountsLoadedState extends AllocatedAccountsState {
  const AllocatedAccountsLoadedState(
      {required this.listAccounts, required this.loadMore});

  final List<AllocatedAccountEntity> listAccounts;
  final bool loadMore;

  @override
  List<Object> get props => [listAccounts, loadMore];
}
