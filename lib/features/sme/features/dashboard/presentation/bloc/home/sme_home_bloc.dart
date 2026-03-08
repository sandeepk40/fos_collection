import "dart:async";

import "package:database/collection/data_sync/sme_ptp_mom_master_data_db_source_impl.dart";
import "package:database/user/user_account_database_connector_impl.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/utils/user_session_info.dart";
import "../../../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../../../../data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "../../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../../../data_sync/inbound/domain/repository/config_master_data_repository.dart";
import "../../../../disposition/sme_record_ptp/data/repository_impl/sme_record_ptp_repository_impl.dart";
import "../../../../disposition/sme_record_ptp/domain/repositories/sme_record_ptp_repository.dart";
import "../../../data/sme_dashboard_repository_impl.dart";
import "../../../domain/entities/sme_home_screen_entity.dart";
import "../../../domain/repository/sme_dashboard_repository.dart";
import "sme_home_event.dart";
import "sme_home_state.dart";

class SmeHomeBloc
    extends Bloc<SmeHomeScreenEvent, SmeHomeScreenCompletedState> {
  late UserInfoRepository userInfoRepository;
  late NetworkConnectivityInfo networkConnectivityInfo;
  late SmeDashboardRepository smeDashboardRepository;
  late SMEPTPMOMMasterDataRepository masterDataRepository;
  late ConfigMasterDataRepository configMasterDataRepository;
  SmeHomeBloc({
    UserInfoRepository? userInfoRepository,
    NetworkConnectivityInfo? networkConnectivityInfo,
    SmeDashboardRepository? smeDashboardRepository,
    SMEPTPMOMMasterDataRepository? masterDataRepositoryObj,
    ConfigMasterDataRepository? configMasterDataRepository,
  }) : super(SmeHomeScreenCompletedState(status: SmeHomeScreenStatus.initial)) {
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    this.networkConnectivityInfo =
        networkConnectivityInfo ?? NetworkConnectivityInfo();
    this.smeDashboardRepository = smeDashboardRepository ??
        SmeDashboardRepositoryImpl(networkInfo: this.networkConnectivityInfo);
    masterDataRepository = masterDataRepositoryObj ??
        SMEPTPMOMMasterDataRepositoryImpl(
            dataSource: SMEPTPMOMMasterDataDBSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.configMasterDataRepository =
        configMasterDataRepository ?? ConfigMasterDataRepositoryImpl();

    on<GetLandingSmeCollectionsEvent>(_getUserInfo);
  }

  FutureOr<void> _getUserInfo(GetLandingSmeCollectionsEvent event,
      Emitter<SmeHomeScreenCompletedState> emit) async {
    late UserInfoEntity userInfoEntity;
    emit(state.copyWith(
      status: SmeHomeScreenStatus.loading,
    ));
    UserSessionInfo().userInfoEntity = await userInfoRepository.getUserInfo();
    userInfoEntity = UserSessionInfo().userInfoEntity;
    if (userInfoEntity.branchCode == null ||
        (userInfoEntity.branchCode?.isEmpty ?? true) ||
        userInfoEntity.mobileNo == null ||
        (userInfoEntity.mobileNo?.isEmpty ?? true)) {
      final Result<UserInfoEntity> result =
          await userInfoRepository.fetchUserInfoData();
      if (result is Success<UserInfoEntity>) {
        UserSessionInfo().userInfoEntity = result.data;
        userInfoEntity = UserSessionInfo().userInfoEntity;
      } else if (result is Fail) {
        handleFailure(emit, result as Fail);
      }
    }
    await _getMasterData();
    await _getConfigMasterData();
    await fetchSmeDashboardDetails(userInfoEntity: userInfoEntity, emit: emit);
  }

  Future fetchSmeDashboardDetails({
    UserInfoEntity? userInfoEntity,
    required Emitter<SmeHomeScreenCompletedState> emit,
  }) async {
    final Result<SmeHomeScreenEntity> resultHomeScreenData =
        await smeDashboardRepository.fetchSmeDashboardDetails(
            sapCode: UserSessionInfo().userInfoEntity.empCode);
    if (resultHomeScreenData is Success<SmeHomeScreenEntity>) {
      _updateHomeScreenData(emit, SmeHomeScreenStatus.success,
          smeHomeScreenEntity: resultHomeScreenData.data,
          userInfoEntity: userInfoEntity);
    } else if (resultHomeScreenData is Fail) {
      handleFailure(emit, resultHomeScreenData as Fail);
    }
  }

  Future<void> _getConfigMasterData() async {
    bool configurationDataResult =
        await configMasterDataRepository.fetchMasterConfigData();
    if (configurationDataResult) {}
  }

  Future<void> _getMasterData() async {
    // emit(state.copyWith(showLoader: true));
    Result<dynamic> result =
        await masterDataRepository.fetchSMEPtpMomMasterData();
    if (result is Success<PTPMOMMasterDataOfflineEntity>) {}
  }

  void handleFailure(Emitter<SmeHomeScreenCompletedState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: SmeHomeScreenStatus.failure));
  }

  Future<void> _updateHomeScreenData(
    Emitter<SmeHomeScreenCompletedState> emit,
    SmeHomeScreenStatus status, {
    SmeHomeScreenEntity? smeHomeScreenEntity,
    UserInfoEntity? userInfoEntity,
  }) async {
    if (userInfoEntity == null) {
      // userInfoEntity = UserSessionInfo().userInfoEntity;
    }
    emit(state.copyWith(
      status: status,
      smeHomeScreenEntity: smeHomeScreenEntity,
      userInfoEntity: userInfoEntity,
    ));
  }
}
