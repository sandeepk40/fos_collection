part of 'locate_on_map_bloc.dart';

@immutable
abstract class LocateOnMapEvent {}

class UpdateLocationOnMap extends LocateOnMapEvent {
  double? latitude;
  double? longitude;

  UpdateLocationOnMap({this.latitude, this.longitude});
}
