import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "vehicle_location_history_response_model.g.dart";

@JsonSerializable()
class VehicleLocationHistoryResponseModel {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "data")
  List<VehicleLocationDetails> data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  VehicleLocationHistoryResponseModel({
    required this.status,
    required this.data,
  });

  factory VehicleLocationHistoryResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$VehicleLocationHistoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$VehicleLocationHistoryResponseModelToJson(this);
}

@JsonSerializable()
class VehicleLocationDetails {
  @JsonKey(name: "latitude")
  String latitude;
  @JsonKey(name: "longitude")
  String longitude;
  @JsonKey(name: "createdDt")
  DateTime createdDt;

  VehicleLocationDetails({
    required this.latitude,
    required this.longitude,
    required this.createdDt,
  });

  factory VehicleLocationDetails.fromJson(Map<String, dynamic> json) =>
      _$VehicleLocationDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleLocationDetailsToJson(this);
}
