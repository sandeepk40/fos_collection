import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../data/datasource/srp_api.dart";
import "../../data/repository_impl/srp_repository_impl.dart";
import "../../domain/entities/srp_entity.dart";
import "../../domain/repository/srp_repository.dart";

part "srp_event.dart";
part "srp_state.dart";

class SRPBloc extends Bloc<SRPEvent, SRPState> {
  late SRPRepository srpRepository;
  int counter = 0;

  SRPBloc({
    SRPRepository? srpRepository,
  }) : super(SRPState(status: SRPStatus.initial)) {
    this.srpRepository = srpRepository ??
        SRPRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          srpApi: SRPApi(
            CollectionNetworkClient().dio,
            // DioHelper.getDioClientMockoon(),
          ),
        );
    on<SRPInitialEvent>(_getSRPInitialData);
    on<GetShortestPathEvent>(_getShortestPath);
    on<OnMarkerTapEvent>(_onMarkerTap);
    on<OnSRPBottomSheetSwipeEvent>(_onSRPBottomSheetSwipeEvent);
    on<OnSRPBottomSheetCardChangeEvent>(_onSRPBottomSheetCardChangeEvent);
    on<AddMarkerOnMapEvent>(_addMarkerOnMapEvent);
  }

  FutureOr<void> _getCurrentLocation(
      SRPInitialEvent event, Emitter<SRPState> emit) async {
    await CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        emit(state.copyWith(
            key: ValueKey(counter++),
            currentLocation: LatLng(position.latitude, position.longitude)));
      } else {
        _handleLocationPermissionFailure(
            kLocationPermissionPermanentlyDenied, emit);
      }
    });
  }

  void _handleLocationPermissionFailure(
      String message, Emitter<SRPState> emit) {
    emit(state.copyWith(
      errorMessage: message,
      status: SRPStatus.failure,
    ));
  }

  Future<void> _getSRPInitialData(
      SRPInitialEvent event, Emitter<SRPState> emit) async {
    emit(state.copyWith(status: SRPStatus.loading));
    await _getCurrentLocation(event, emit);
    final Result<SRPDataEntity> result = await srpRepository.fetchSRPAccounts();
    if (result is Success<SRPDataEntity>) {
      emit(state.copyWith(
          srpDataEntity: result.data, status: SRPStatus.success));

      if (state.srpDataEntity?.srpDetailsEntity != null) {
        add(OnMarkerTapEvent(
            latLng: state.srpDataEntity?.srpDetailsEntity?.first.latLng ??
                LatLng(0, 0)));
      }
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }

  void _handleFailure(Emitter<SRPState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "", status: SRPStatus.failure));
  }

  void _getShortestPath(GetShortestPathEvent event, Emitter<SRPState> emit) {
    state.srpDataEntity?.srpDetailsEntity?.forEach((element) {
      final latLng = element.latLng!;
      if (state.currentLocation != null) {
        final distance = Geolocator.distanceBetween(
            state.currentLocation!.latitude,
            state.currentLocation!.longitude,
            latLng.latitude,
            latLng.longitude);
        element.distance = distance;
      }
    });
    state.srpDataEntity?.srpDetailsEntity?.sort((a, b) {
      return a.distance.compareTo(b.distance);
    });
    int startIndex = 1;
    int endIndex = 0;
    state.srpDataEntity?.srpDetailsEntity?.asMap().forEach((index, element) {
      bool isSingleAccountEntity = element.srpAccountsListEntity?.length == 1;

      endIndex += isSingleAccountEntity
          ? 1
          : (element.srpAccountsListEntity?.length ?? 1);
      if (index != 0) {
        startIndex = isSingleAccountEntity
            ? endIndex
            : (endIndex - (element.srpAccountsListEntity?.length ?? 1) + 1);
      }
      element.startIndex = startIndex;
      element.endIndex = endIndex;
    });
    emit(state.copyWith(status: SRPStatus.receivedShortestPath));
  }

  FutureOr<void> _onMarkerTap(
      OnMarkerTapEvent event, Emitter<SRPState> emit) async {
    final srpDetailEntity = state.srpDataEntity?.srpDetailsEntity
        ?.firstWhere((e) => e.latLng == event.latLng);
    if (srpDetailEntity != null) {
      emit(state.copyWith(
          key: ValueKey(counter++),
          isSwipeUp: false,
          activeCardPage: 0,
          selectedSRPDetailsEntity: srpDetailEntity,
          status: SRPStatus.updateBottomSheet));
    }
  }

  FutureOr<void> _onSRPBottomSheetSwipeEvent(
      OnSRPBottomSheetSwipeEvent event, Emitter<SRPState> emit) {
    emit(state.copyWith(
        key: ValueKey(counter++),
        isSwipeUp: event.isSwipeUp,
        status: SRPStatus.updateBottomSheet));
  }

  FutureOr<void> _onSRPBottomSheetCardChangeEvent(
      OnSRPBottomSheetCardChangeEvent event, Emitter<SRPState> emit) {
    emit(state.copyWith(
      key: ValueKey(counter++),
      activeCardPage: event.activeCardPage,
    ));
  }

  FutureOr<void> _addMarkerOnMapEvent(
      AddMarkerOnMapEvent event, Emitter<SRPState> emit) {
    emit(state.copyWith(key: ValueKey(counter++)));
  }
}
