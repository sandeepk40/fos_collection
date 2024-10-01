part of "../../../locate_map/presentation/bloc/locate_on_map_bloc.dart";

sealed class LocateOnMapEvent {}

final class UpdateLocationOnMap extends LocateOnMapEvent {
  final double? latitude;
  final double? longitude;

  UpdateLocationOnMap({this.latitude, this.longitude});
}
