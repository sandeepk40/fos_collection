part of "allocated_accounts_filter_bloc.dart";

abstract class AllocatedAccountsFilterState extends Equatable{}

class FilterInitial extends AllocatedAccountsFilterState {
  @override
  List<Object?> get props => [];
}

class FetchedAllocatedAccountsFilterDataState extends AllocatedAccountsFilterState{
  final List<CategoryEntity> filterData;
  FetchedAllocatedAccountsFilterDataState(this.filterData);

  @override
  List<Object?> get props =>[filterData];
}

class FilterLoadingState extends AllocatedAccountsFilterState{
  @override

  List<Object?> get props => [];
}

