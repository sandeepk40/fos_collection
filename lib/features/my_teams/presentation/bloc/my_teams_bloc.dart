import "package:collection/collection.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/utils/user_session_info.dart";
import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "../../../common/collection_summary/data/repo_impl/collection_summary_repo_impl.dart";
import "../../../common/collection_summary/domain/repo/collection_summary_repo.dart";
import "../../../common/collection_summary/domain/sync_status.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/repository_imp/my_teams_repository_impl.dart";
import "../../domain/entities/my_teams_data.dart";
import "../../domain/repositories/my_teams_repository.dart";
import "my_teams_details_state.dart";
import "my_teams_event.dart";

class MyTeamsScreenBloc extends Bloc<MyTeamsEvent, MyTeamsState> {
  late MyTeamsRepository repository;
  late CollectionSummaryRepo collectionSummaryRepo;

  MyTeamsScreenBloc(
      {MyTeamsRepository? repository,
      CollectionSummaryRepo? collectionSummaryRepo})
      : super(MyTeamsState(status: MyTeamsStatus.initial)) {
    this.repository = repository ??
        MyTeamsRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    this.collectionSummaryRepo = collectionSummaryRepo ??
        CollectionSummaryRepoImpl(networkInfo: NetworkConnectivityInfo());
    on<MyTeamsInitialEvent>(_eventGetMyTeamsDetails);
    on<MyTeamsTypeChange>(_eventShowSelectedData);
    on<MyTeamsRefreshData>(_eventRefreshData);
  }

  void handleFailure(Emitter<MyTeamsState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: MyTeamsStatus.failure));
  }

  Future<void> _eventGetMyTeamsDetails(
      MyTeamsInitialEvent event, Emitter<MyTeamsState> emit) async {
    emit(state.copyWith(status: MyTeamsStatus.loading));
    UserInfoEntity? userInfoEntity = UserSessionInfo().userInfoEntity;
    final Result<MyTeamsData?> result = await repository.getMyTeamsDetails(
        userInfoEntity.empCode ?? "",
        userInfoEntity.userType ?? UserType.blm,
        userInfoEntity.userRole ?? UserRole.none,
        userInfoEntity.userAccessType ?? UserAccessType.fieldExecutive);
    if (result is Success<MyTeamsData?>) {
      final defaultTabSelected =  result.data?.myTeamsData.firstOrNull?.type ?? CollectionSummaryType.undefined;
      final selectedItem = await _filterData(
          result.data?.myTeamsData,
          defaultTabSelected);
      emit(state.copyWith(
          teamsData: result.data,
          status: MyTeamsStatus.success,
          newSelected: defaultTabSelected,
          selectedData: selectedItem));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }

  Future<void> _eventShowSelectedData(
      MyTeamsTypeChange event, Emitter<MyTeamsState> emit) async {
    emit(state.copyWith(
        newSelected: event.selectedType, status: MyTeamsStatus.loading));
    final selectedItem =
        await _filterData(state.data.myTeamsData, event.selectedType);
    await Future.delayed(Duration(milliseconds: 15));
    emit(state.copyWith(
        newSelected: event.selectedType,
        selectedData: selectedItem,
        status: MyTeamsStatus.success));
  }

  Future<TeamsSummaryData?> _filterData(List<TeamsSummaryData>? myTeamsData,
      CollectionSummaryType selectedType) async {
    return Future.value(myTeamsData
        ?.firstWhereOrNull((element) => element.type == selectedType));
  }

  Future<void> _eventRefreshData(
      MyTeamsRefreshData event, Emitter<MyTeamsState> emit) async {
    emit(state.copyWith(
        teamsData: state.data.copyWith(status: SyncStatus.inProgress)));
    final Result<bool> result = await collectionSummaryRepo.refreshTeamsData();
    if (result is Success<bool>) {
      if (!result.data) {
        emit(state.copyWith(
            teamsData: state.data.copyWith(status: SyncStatus.failed)));
      }
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
      emit(state.copyWith(
          teamsData: state.data.copyWith(status: SyncStatus.failed)));
    }
  }
}
