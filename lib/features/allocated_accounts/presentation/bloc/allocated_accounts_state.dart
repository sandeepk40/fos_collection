part of 'allocated_accounts_bloc.dart';

abstract class AllocatedAccountsState extends Equatable {
  const AllocatedAccountsState();

  @override
  List<Object> get props => [];
}

class AllocatedAccountsInitialState extends AllocatedAccountsState {}

class AllocatedAccountsErrorState extends AllocatedAccountsState {
  const AllocatedAccountsErrorState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class AllocatedAccountsLoadedState extends AllocatedAccountsState {
  const AllocatedAccountsLoadedState(
      {required this.listAccounts,
      required this.loadMore,
      required this.totalAllocatedAccounts});

  final List<AllocatedAccountEntity> listAccounts;
  final bool loadMore;
  final int totalAllocatedAccounts;

  @override
  List<Object> get props => [listAccounts, loadMore, totalAllocatedAccounts];
}
