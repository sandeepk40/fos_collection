part of 'filter_bloc.dart';

@immutable
abstract class FilterEvent {}

class FetchFilterDataEvent extends FilterEvent{}

class FilterAppliedEvent extends FilterEvent{

  List<MainFilterCategory> filterData;
  FilterAppliedEvent(this.filterData);
}


