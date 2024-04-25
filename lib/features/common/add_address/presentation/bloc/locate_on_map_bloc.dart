import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
//TODO: This will use in later part
// import "package:google_maps_flutter/google_maps_flutter.dart";
import 'package:meta/meta.dart';

import "../../../../../core/utils/common_utils.dart";

part 'locate_on_map_event.dart';

part 'locate_on_map_state.dart';

class LocateOnMapBloc extends Bloc<LocateOnMapEvent, LocateOnMapDataState> {
  LocateOnMapBloc() : super(LocateOnMapDataState()) {
    on<UpdateLocationOnMap>(_updateLocation);
  }

  int counter = 0;

  int uniqueStateCounter() {
    counter = counter + 1;
    return counter;
  }

  FutureOr<void> _updateLocation(
      UpdateLocationOnMap event, Emitter<LocateOnMapDataState> emit) async {
    //TODO: This will use in later part
    // if (event.latitude != null && event.longitude != null) {
    //   emit(state.copyWith(
    //       stateCounter: uniqueStateCounter(),
    //       latLng: LatLng(event.latitude ?? 0, event.longitude ?? 0),
    //       locateOnMapStatus: LocateOnMapStatus.success));
    // } else {
    //   emit(state.copyWith(locateOnMapStatus: LocateOnMapStatus.showloader));
    //   await CommonUtils.getCurrentPosition().then((position) {
    //     if (position != null) {
    //       emit(state.copyWith(
    //           stateCounter: uniqueStateCounter(),
    //           latLng: LatLng(position.latitude, position.longitude),
    //           locateOnMapStatus: LocateOnMapStatus.success));
    //     } else {
    //       emit(state.copyWith(
    //           stateCounter: uniqueStateCounter(),
    //           locateOnMapStatus: LocateOnMapStatus.success));
    //     }
    //   });
    // }
  }
}
