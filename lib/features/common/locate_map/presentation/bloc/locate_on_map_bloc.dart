import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import 'package:geocoding/geocoding.dart';
import 'package:meta/meta.dart';

import '../../../../../core/utils/common_utils.dart';
import "../../domain/entities/locate_map_address.dart";

part '../../../locate_map/presentation/bloc/locate_on_map_event.dart';

part 'locate_on_map_state.dart';

class LocateOnMapBloc extends Bloc<LocateOnMapEvent, LocateOnMapDataState> {
  final GeocodingPlatform? geocodingPlatform;

  LocateOnMapBloc({GeocodingPlatform? geocodingPlatform})
      : geocodingPlatform = geocodingPlatform ?? GeocodingPlatform.instance,
        super(LocateOnMapDataState()) {
    on<UpdateLocationOnMap>(_updateLocation);
  }

  int counter = 0;

  int uniqueStateCounter() {
    counter = counter + 1;
    return counter;
  }

  Future<LocateMapAddress>? getLocateMapAddress(
      double latitude, double longitude) async {
    List<Placemark>? placemarks =
        await geocodingPlatform?.placemarkFromCoordinates(latitude, longitude);
    if (placemarks != null && placemarks.isNotEmpty) {
      String state = placemarks.first.administrativeArea ?? "";
      String district = placemarks.first.subAdministrativeArea ?? "";
      String zipCode = placemarks.first.postalCode ?? "";
      String addressLine1 = placemarks.first.street ?? "";
      String addressLine2 = placemarks.first.subLocality ?? "";
      String addressLine3 = placemarks.first.locality ?? "";
      String pinCode = placemarks.first.postalCode ?? "";
      String fullAddress =
          "$addressLine1, $addressLine2, $addressLine3, $district, $state, $zipCode";
      return LocateMapAddress(
          addressLine1: addressLine1,
          addressLine2: addressLine2,
          addressLine3: addressLine3,
          latitude: latitude,
          longitude: longitude,
          city: addressLine3,
          state: state,
          district: district,
          fullAddress: fullAddress,
          pinCode: pinCode);
    } else {
      return Future.value();
    }
  }

  FutureOr<void> _updateLocation(
      UpdateLocationOnMap event, Emitter<LocateOnMapDataState> emit) async {
    //TODO: This will use in later part
    if (event.latitude != null && event.longitude != null) {
      LocateMapAddress? locateMapAddress =
          await getLocateMapAddress(event.latitude ?? 0, event.longitude ?? 0);
      emit(state.copyWith(
          locateMapAddress: locateMapAddress,
          stateCounter: uniqueStateCounter(),
          latLng: LatLng(event.latitude ?? 0, event.longitude ?? 0),
          locateOnMapStatus: LocateOnMapStatus.success));
    } else {
      emit(state.copyWith(locateOnMapStatus: LocateOnMapStatus.showloader));
      Position? position = await CommonUtils.getCurrentPosition();
      if (position != null) {
        LocateMapAddress? locateMapAddress =
            await getLocateMapAddress(position.latitude, position.longitude);
        emit(state.copyWith(
            locateMapAddress: locateMapAddress,
            stateCounter: uniqueStateCounter(),
            latLng: LatLng(position.latitude, position.longitude),
            locateOnMapStatus: LocateOnMapStatus.success));
      } else {
        emit(state.copyWith(
            stateCounter: uniqueStateCounter(),
            locateOnMapStatus: LocateOnMapStatus.currentLocationNotFound));
      }
    }
  }
}
