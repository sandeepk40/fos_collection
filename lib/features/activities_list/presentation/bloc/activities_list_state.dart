part of "activities_list_bloc.dart";

enum ActivitiesListStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

final class ActivitiesListState extends Equatable {
  ActivitiesListStatus status;
  String errorMessage;
  ActivityListEntity? activity;
  ActivitiesListState(
      {this.status = ActivitiesListStatus.none,
      this.errorMessage = "",
      this.activity});

  ActivitiesListState copyWith(
      {ActivitiesListStatus? status,
      String? errorMessage,
      ActivityListEntity? activity}) {
    return ActivitiesListState(
        activity: activity ?? this.activity,
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status);
  }

  @override
  List<Object> get props => [status, errorMessage];
}

final class ActivitiesListInitial extends ActivitiesListState {}

final class ActivitiesListFailure extends ActivitiesListState {}
