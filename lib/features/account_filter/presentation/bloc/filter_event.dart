part of 'filter_bloc.dart';

@immutable
abstract class FilterEvent {}

class FetchFilterDataEvent extends FilterEvent{}

class ClearAllFilterDataEvent extends FilterEvent{}



