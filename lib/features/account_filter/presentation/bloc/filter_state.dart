part of 'filter_bloc.dart';

@immutable
abstract class FilterState extends Equatable{}

class FilterInitial extends FilterState {
  @override
  List<Object?> get props => [];
}

class FetchedFilterDataState extends FilterState{
  List<MainFilterCategory> filterData;
  FetchedFilterDataState(this.filterData);

  @override
  List<Object?> get props =>[filterData];
}

class FilterLoadingState extends FilterState{
  @override

  List<Object?> get props => [];
}

