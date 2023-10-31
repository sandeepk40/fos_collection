part of 'sort_bloc.dart';

@immutable
abstract class SortEvent {}
class FetchSortDataEvent extends SortEvent{}
class LoadingSortDataEvent extends SortEvent{}

