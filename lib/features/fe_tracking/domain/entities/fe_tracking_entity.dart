import "package:equatable/equatable.dart";

class FETrackingDataEntity with EquatableMixin {
  FETrackingDataEntity({
    this.trackingEntity,
  });

  final List<FETrackingEntity>? trackingEntity;

  @override
  List<Object?> get props => [trackingEntity];
}

class FETrackingEntity with EquatableMixin {
  FETrackingEntity({
    this.empCode,
    this.latitude,
    this.longitude,
    this.updatedDate,
    this.name,
    this.mobileNo,
  });

  final String? empCode;
  final String? latitude;
  final String? longitude;
  final DateTime? updatedDate;
  final String? name;
  final String? mobileNo;

  @override
  List<Object?> get props =>
      [empCode, latitude, longitude, updatedDate, name, mobileNo];
}
