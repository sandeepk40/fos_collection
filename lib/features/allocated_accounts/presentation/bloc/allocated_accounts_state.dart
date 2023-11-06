part of "allocated_accounts_bloc.dart";

abstract class AllocatedAccountsState extends Equatable {
  const AllocatedAccountsState();

  @override
  List<Object> get props => [];
}

class AllocatedAccountsInitialState extends AllocatedAccountsState {
  const AllocatedAccountsInitialState({this.isSearched = false});
  final bool isSearched;
  @override
  List<Object> get props => [isSearched];
}

class AllocatedAccountsErrorState extends AllocatedAccountsState {
  const AllocatedAccountsErrorState(this.errorMessage,
      {this.isSearched = false});

  final String errorMessage;
  final bool isSearched;

  @override
  List<Object> get props => [errorMessage, isSearched];
}

class AllocatedAccountsLoadedState extends AllocatedAccountsState {
  const AllocatedAccountsLoadedState(
      {required this.listAccounts,
      required this.loadMore,
      required this.totalAllocatedAccounts,
      this.isSearched = false});

  final List<AllocatedAccountEntity> listAccounts;
  final bool loadMore;
  final int totalAllocatedAccounts;
  final bool isSearched;

  @override
  List<Object> get props =>
      [listAccounts, loadMore, totalAllocatedAccounts, isSearched];
}

class SearchInitialState extends AllocatedAccountsState {}

class SearchTapState extends AllocatedAccountsState {}
