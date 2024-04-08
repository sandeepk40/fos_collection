import "package:database/user/user_account_database_connectorImpl.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../common/user/domain/repository/user_info_repository.dart";
import "../../data/repository_imp/my_teams_repository_impl.dart";
import "../../domain/entities/my_teams_data.dart";
import "../../domain/repositories/my_teams_repository.dart";
import "my_teams_details_state.dart";
import "my_teams_event.dart";

class MyTeamsScreenBloc extends Bloc<MyTeamsEvent, MyTeamsState> {
  late MyTeamsRepository repository;
  late UserInfoRepository? userInfoRepository;

  MyTeamsScreenBloc(
      {MyTeamsRepository? repository, UserInfoRepository? userInfoRepository})
      : super(MyTeamsState(status: MyTeamsStatus.initial)) {
    this.repository = repository ??
        MyTeamsRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    on<MyTeamsInitialEvent>(_geMyTeamsDetails);
  }

  void handleFailure(Emitter<MyTeamsState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: MyTeamsStatus.failure));
  }

  Future<void> _geMyTeamsDetails(
      MyTeamsInitialEvent event, Emitter<MyTeamsState> emit) async {
    emit(state.copyWith(status: MyTeamsStatus.loading));
    UserInfoEntity? userInfoEntity = await userInfoRepository?.getUserInfo();
    final Result<MyTeamsData?> result = await repository.getMyTeamsDetails(
        userInfoEntity?.empCode ?? "",
        userInfoEntity?.userType ?? UserType.blm,
        userInfoEntity?.userRole ?? UserRole.none,
        userInfoEntity?.userAccessType ?? UserAccessType.fieldExecutive);
    if (result is Success<MyTeamsData?>) {
      emit(state.copyWith(
          teamsData: result.data,
          status: MyTeamsStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
