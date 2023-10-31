part of 'sort_bloc.dart';

@immutable
abstract class SortState {}

class SortInitial extends SortState {}
class FetchedSortDataState extends SortState{
  List<SubFilterCategory> sortData;
  FetchedSortDataState(this.sortData);
  @override
  List<Object?> get props => [];

}

class SortLoadingState extends SortState{
  @override

  List<Object?> get props => [];
}
