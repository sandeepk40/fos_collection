import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:flutter/cupertino.dart";
import "package:geolocator/geolocator.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:test/expect.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../network/network_service.dart";
import "../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../common/user/domain/repository/user_info_repository.dart";
import "../../data/datasource/fe_tracking_api.dart";
import "../../data/repository_impl/fe_tracking_repository_impl.dart";
import "../../domain/entities/fe_tracking_entity.dart";
import "../../domain/repositories/fe_tracking_repository.dart";
import "fe_tracking_event.dart";
import "fe_tracking_state.dart";

class FETrackingBloc extends Bloc<FETrackingEvent, FETrackingState> {
  late FETrackingRepository feTrackingRepository;
  late UserInfoRepository userInfoRepository;
  int counter = 0;

  FETrackingBloc({
    FETrackingRepository? feTrackingRepository,
    UserInfoRepository? userInfoRepository,
  }) : super(FETrackingState(status: FETrackingStatus.initial)) {
    this.feTrackingRepository = feTrackingRepository ??
        FETrackingRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            feTrackingApi: FETrackingApi(CollectionNetworkClient().dio));
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));

    on<FETrackingInitialEvent>(_getFETrackingDetails);
  }

  Future<void> _getFETrackingDetails(
      FETrackingInitialEvent event, Emitter<FETrackingState> emit) async {
    Position? position = await CommonUtils.getCurrentPosition();
    emit(state.copyWith(
        key: ValueKey(counter++), status: FETrackingStatus.loading));
    UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();
    var reporterList = userInfoEntity.reporteesList ?? [];
    List<String> userIdList = reporterList
        .where((element) =>
            (element.sapCode != null && (element.sapCode ?? "").isNotEmpty))
        .map((item) => item.sapCode!)
        .toList();
    final Result<FETrackingDataEntity> result = await feTrackingRepository
        .getFETrackingDetails(userIds: userIdList.join(","));
    if (result is Success<FETrackingDataEntity>) {
      emit(state.copyWith(
          key: ValueKey(counter++),
          status: FETrackingStatus.success,
          currentLocation: position != null
              ? LatLng(position.latitude ?? 0, position.longitude ?? 0)
              : LatLng(0, 0),
          trackingDataEntity: result.data));
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }

  void _handleFailure(Emitter<FETrackingState> emit, Fail failure) {
    emit(state.copyWith(
        key: ValueKey(counter++),
        status: FETrackingStatus.failure,
        errorMessage: failure.errorMessage));
  }

  Future<void> _getLocationDetails(Emitter<FETrackingState> emit) async {
    await CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        emits(state.copyWith(
            key: ValueKey(counter++),
            currentLocation: LatLng(position.latitude, position.longitude)));
      } else {
        handleLocationPermissionFailure(
            kLocationPermissionPermanentlyDenied, emit);
      }
    });
  }

  void handleLocationPermissionFailure(
      String message, Emitter<FETrackingState> emit) {
    emit(state.copyWith(
      key: ValueKey(counter++),
      errorMessage: message,
      status: FETrackingStatus.failure,
    ));
  }
}
