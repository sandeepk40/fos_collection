part of "activities_list_bloc.dart";

sealed class ActivitiesListEvent extends Equatable {
  const ActivitiesListEvent();

  @override
  List<Object> get props => [];
}

class ActivitiesListInitialEvent extends ActivitiesListEvent {
  ActivitiesListInitialEvent();
}
