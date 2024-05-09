import "dart:async";

import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:flutter/cupertino.dart";
import "package:geolocator/geolocator.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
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
            feTrackingApi: FETrackingApi(CollectionNetworkClient().dio
                //DioHelper.getDioClientMockoon()
                ));
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));

    on<FETrackingInitialEvent>(_getFETrackingDetails);
    on<OnFETrackingBottomSheetSwipeEvent>(_onFETrackingBottomSheetSwipeEvent);
    on<OnFETrackingAddMarkerOnMapEvent>(_addMarkerOnMapEvent);
    on<OnFETrackingMarkerTapEvent>(_onMarkerTap);
  }

  Future<void> _getFETrackingDetails(
      FETrackingInitialEvent event, Emitter<FETrackingState> emit) async {
    emit(state.copyWith(
        key: ValueKey(counter++), status: FETrackingStatus.loading));
    Position? position = await CommonUtils.getCurrentPosition();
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
              ? LatLng(position.latitude, position.longitude)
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

  void handleLocationPermissionFailure(
      String message, Emitter<FETrackingState> emit) {
    emit(state.copyWith(
      key: ValueKey(counter++),
      errorMessage: message,
      status: FETrackingStatus.failure,
    ));
  }

  FutureOr<void> _onFETrackingBottomSheetSwipeEvent(
      OnFETrackingBottomSheetSwipeEvent event, Emitter<FETrackingState> emit) {
    emit(state.copyWith(
        key: ValueKey(counter++),
        isSwipeUp: event.isSwipeUp,
        status: FETrackingStatus.updateBottomSheet));
  }

  FutureOr<void> _addMarkerOnMapEvent(
      OnFETrackingAddMarkerOnMapEvent event, Emitter<FETrackingState> emit) {
    emit(state.copyWith(
        key: ValueKey(counter++), status: FETrackingStatus.mapReload));
  }

  FutureOr<void> _onMarkerTap(
      OnFETrackingMarkerTapEvent event, Emitter<FETrackingState> emit) async {
    final trackingDataEntity = state.trackingDataEntity?.trackingEntity
        ?.firstWhere((e) => e.empCode == event.userId);
    if (trackingDataEntity != null) {
      emit(state.copyWith(
          key: ValueKey(counter++),
          isSwipeUp: false,
          selectedTrackingEntity: trackingDataEntity,
          status: FETrackingStatus.updateBottomSheet));
    }
  }
}
