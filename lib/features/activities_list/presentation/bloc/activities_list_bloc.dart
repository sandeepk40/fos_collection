import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../data/repository_imp/activity_list_repository_impl.dart";
import "../../domain/entities/activity_list_entity.dart";
import "../../domain/repositories/activity_list_repository.dart";

part "activities_list_event.dart";
part "activities_list_state.dart";

class ActivitiesListBloc
    extends Bloc<ActivitiesListEvent, ActivitiesListState> {
  late ActivityListRepository repository;

  ActivitiesListBloc({ActivityListRepository? repository})
      : super(ActivitiesListInitial()) {
    this.repository = repository ??
        ActivityListRepositoryImpl(networkInfo: NetworkConnectivityInfo());

    on<ActivitiesListInitialEvent>(_eventGetMyDetailedList);
  }
  Future<void> _eventGetMyDetailedList(
      ActivitiesListEvent event, Emitter<ActivitiesListState> emit) async {
    emit(ActivitiesListState(status: ActivitiesListStatus.loading));

    Result<ActivityListEntity> result =
        await repository.getActivityListResponse();

    if (result is Success<ActivityListEntity>) {
      emit(ActivitiesListState(
          activity: result.data, status: ActivitiesListStatus.success));
    } else {
      emit(ActivitiesListState(status: ActivitiesListStatus.failure));
    }
  }
}
