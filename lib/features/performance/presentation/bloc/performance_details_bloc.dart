import "package:database/user/user_account_database_connectorImpl.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../common/user/domain/repository/user_info_repository.dart";
import "../../../data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "../../../data_sync/inbound/domain/repository/config_master_data_repository.dart";
import "../../data/model/performance_details_request_model.dart";
import "../../data/model/performance_details_response_model.dart";
import "../../data/repository_imp/performance_details_repository_impl.dart";
import "../../domain/entities/performance_entity.dart";
import "../../domain/entities/performance_table_entity.dart";
import "../../domain/repositories/performance_details_repository.dart";
import "performance_details_event.dart";
import "performance_details_state.dart";

class PerformanceDetailsScreenBloc
    extends Bloc<PerformanceDetailsEvent, PerformanceDetailsState> {
  late PerformanceDetailsRepository performanceDetailsRepository;
  late UserInfoRepository? userInfoRepository;
  late ConfigMasterDataRepository configMasterDataRepository;

  PerformanceDetailsScreenBloc(
      {PerformanceDetailsRepository? performanceDetailsRepository,
      UserInfoRepository? userInfoRepository,
      ConfigMasterDataRepository? configMasterDataRepository})
      : super(
            PerformanceDetailsState(status: PerformanceDetailsStatus.initial, data: {})) {
    this.performanceDetailsRepository = performanceDetailsRepository ??
        PerformanceDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo());
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    this.configMasterDataRepository =
        configMasterDataRepository ?? ConfigMasterDataRepositoryImpl();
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
            PerformanceDetailsRequestModel(
                reportees: userInfoEntity?.reporteesList),
            userInfoEntity?.empCode ?? "",
            userInfoEntity?.userType ?? UserType.blm,
            userInfoEntity?.userRole ?? UserRole.none,
            userInfoEntity?.userAccessType ?? UserAccessType.fieldExecutive
        );
    if (result is Success<PerformanceTableEntity?>) {
      emit(state.copyWith(
          data: result.data?.performanceMatrix,
          headerRows: result.data?.headerRows,
          status: PerformanceDetailsStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
