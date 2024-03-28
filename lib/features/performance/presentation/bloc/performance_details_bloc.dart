import "package:database/user/user_account_database_connectorImpl.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../common/user/domain/repository/user_info_repository.dart";
import "../../data/repository_imp/performance_details_repository_impl.dart";
import "../../domain/entities/performance_table_entity.dart";
import "../../domain/repositories/performance_details_repository.dart";
import "performance_details_event.dart";
import "performance_details_state.dart";

class PerformanceDetailsScreenBloc
    extends Bloc<PerformanceDetailsEvent, PerformanceDetailsState> {
  late PerformanceDetailsRepository performanceDetailsRepository;
  late UserInfoRepository? userInfoRepository;

  PerformanceDetailsScreenBloc(
      {PerformanceDetailsRepository? performanceDetailsRepository,
      UserInfoRepository? userInfoRepository})
      : super(PerformanceDetailsState(
            status: PerformanceDetailsStatus.initial, bodyData: {})) {
    this.performanceDetailsRepository = performanceDetailsRepository ??
        PerformanceDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo());
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    on<PerformanceDetailsInitialEvent>(_getPerformanceDetails);
  }

  void handleFailure(Emitter<PerformanceDetailsState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: PerformanceDetailsStatus.failure));
  }

  Future<void> _getPerformanceDetails(PerformanceDetailsInitialEvent event,
      Emitter<PerformanceDetailsState> emit) async {
    emit(state.copyWith(status: PerformanceDetailsStatus.loading));
    UserInfoEntity? userInfoEntity = await userInfoRepository?.getUserInfo();
    final Result<PerformanceTableEntity?> result =
        await performanceDetailsRepository.getReporteesPerformanceDetails(
            userInfoEntity?.empCode ?? "",
            userInfoEntity?.userType ?? UserType.blm,
            userInfoEntity?.userRole ?? UserRole.none,
            userInfoEntity?.userAccessType ?? UserAccessType.fieldExecutive);
    if (result is Success<PerformanceTableEntity?>) {
      emit(state.copyWith(
          data: result.data?.performanceMatrix,
          headerRows: result.data?.headerRows,
          totalCount: result.data?.totalNoOfContracts,
          status: PerformanceDetailsStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
