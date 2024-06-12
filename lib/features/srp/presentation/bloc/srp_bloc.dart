import "dart:async";

import "package:bloc/bloc.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:flutter_polyline_points/flutter_polyline_points.dart";
import "package:geolocator/geolocator.dart";
import "package:google_maps_directions/google_maps_directions.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/location_helper.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../data/datasource/srp_api.dart";
import "../../data/repository_impl/srp_repository_impl.dart";
import "../../domain/entities/srp_entity.dart";
import "../../domain/repository/srp_repository.dart";
import "../../srp_constants.dart";

part "srp_event.dart";
part "srp_state.dart";

class SRPBloc extends Bloc<SRPEvent, SRPState> {
  late SRPRepository srpRepository;
  late LocationHelper? locationHelper;
  late DirectionsRepository? directionsRepository;
  int counter = 0;

  SRPBloc({
    SRPRepository? srpRepository,
    LocationHelper? locationHelper,
    DirectionsRepository? directionsRepository,
  }) : super(SRPState(status: SRPStatus.initial)) {
    this.srpRepository = srpRepository ??
        SRPRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          srpApi: SRPApi(
            CollectionNetworkClient().dio,
            // DioHelper.getDioClientMockoon(),
          ),
        );
    this.locationHelper = locationHelper ?? LocationHelper();
    this.directionsRepository = directionsRepository ?? DirectionsRepository();
    on<SRPInitialEvent>(_getSRPInitialData);
    on<GetShortestPathEvent>(_getShortestPath);
    on<OnMarkerTapEvent>(_onMarkerTap);
    on<OnSRPBottomSheetSwipeEvent>(_onSRPBottomSheetSwipeEvent);
    on<OnSRPBottomSheetCardChangeEvent>(_onSRPBottomSheetCardChangeEvent);
    on<AddMarkerOnMapEvent>(_addMarkerOnMapEvent);
    on<MapDirectionAPIFailureEvent>(_mapDirectionAPIFailureEvent);
  }

  FutureOr<void> _getCurrentLocation(
      SRPInitialEvent event, Emitter<SRPState> emit) async {
    await locationHelper?.getCurrentPosition().then((position) {
      if (position != null) {
        emit(state.copyWith(
            key: ValueKey(counter++),
            currentLocation: LatLng(position.latitude, position.longitude)));
      } else {
        _handleFailureWithMessage(kLocationPermissionPermanentlyDenied, emit);
      }
    });
  }

  void _handleFailureWithMessage(String message, Emitter<SRPState> emit) {
    emit(state.copyWith(
      isMarkerAndPathLoading: false,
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
          srpDataEntity: result.data,
          isMarkerAndPathLoading: true,
          status: SRPStatus.success));
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }

  void _handleFailure(Emitter<SRPState> emit, Fail failure) {
    if (failure.errorCode == kStatusCode408) {
      emit(state.copyWith(
          errorMessage: failure.errorMessage ?? "",
          status: SRPStatus.timeoutFailurePopup));
    } else {
      emit(state.copyWith(
          errorMessage: failure.errorMessage ?? "", status: SRPStatus.failure));
    }
  }

  Future<void> _getShortestPath(
      GetShortestPathEvent event, Emitter<SRPState> emit) async {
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
    await _getDirectionPoints(emit);
  }

  FutureOr<void> _onMarkerTap(
      OnMarkerTapEvent event, Emitter<SRPState> emit) async {
    if (state.srpDataEntity?.srpDetailsEntity?.isNotEmpty ?? false) {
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
    emit(state.copyWith(
        key: ValueKey(counter++),
        isMarkerAndPathLoading: false,
        status: SRPStatus.updateBottomSheet));
    if (state.srpDataEntity?.srpDetailsEntity?.isNotEmpty ?? false) {
      add(OnMarkerTapEvent(
          latLng: state.srpDataEntity?.srpDetailsEntity?.first.latLng ??
              LatLng(0, 0)));
    }
  }

  FutureOr<void> _mapDirectionAPIFailureEvent(
      MapDirectionAPIFailureEvent event, Emitter<SRPState> emit) {
    _handleFailureWithMessage(event.errorMessage, emit);
  }

  FutureOr<void> _getDirectionPoints(Emitter<SRPState> emit) async {
    if (state.currentLocation == null) return;
    final locations =
        state.srpDataEntity?.srpDetailsEntity?.map((e) => e.latLng!).toList() ??
            [];
    locations.insert(0, state.currentLocation!);
    Map<PolylineId, Polyline> mapPolylines = {};

    await Future.forEach<LatLng>(locations, (element) async {
      final index = locations.indexOf(element);
      if (index == 0) return;
      try {
        final points = await _getDirections(locations[index - 1], element);
        final PolylineId polylineId =
            PolylineId("${SRPConstants.polylineId}$index");
        final Polyline polyline = Polyline(
          polylineId: polylineId,
          consumeTapEvents: true,
          color: AppColors.secondaryLightBlue3,
          width: Constants.kSize8.toInt(),
          points: points,
          startCap: Cap.roundCap,
          endCap: Cap.roundCap,
        );
        mapPolylines[polylineId] = polyline;
      } catch (e) {
        add(MapDirectionAPIFailureEvent(errorMessage: e.toString()));
      }
    });
    emit(state.copyWith(
      mapPolylines: mapPolylines,
      status: SRPStatus.receivedShortestPath,
    ));
  }

  Future<List<LatLng>> _getDirections(LatLng origin, LatLng destination) async {
    Directions directions = await directionsRepository!.get(
        origin: AddressPoint(lat: origin.latitude, lng: origin.longitude),
        destination:
            AddressPoint(lat: destination.latitude, lng: destination.longitude),
        googleAPIKey: GoogleMapInfo.mapKey);
    DirectionRoute route = directions.shortestRoute;

    return PolylinePoints()
        .decodePolyline(route.overviewPolyline.points)
        .map((point) => LatLng(point.latitude, point.longitude))
        .toList();
  }
}
