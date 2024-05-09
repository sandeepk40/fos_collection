import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

import "../../../common/collection_summary/domain/model/json_date_time_converter.dart";

part "fe_tracking_response_model.g.dart";

@JsonSerializable()
class FETrackingResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  List<FETrackingDataModel>? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  FETrackingResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory FETrackingResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FETrackingResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$FETrackingResponseModelToJson(this);
}

@JsonSerializable()
@DateTimeConverter()
class FETrackingDataModel {
  @JsonKey(name: "empCode", defaultValue: "")
  String? empCode;

  @JsonKey(name: "latitude", defaultValue: "")
  String? latitude;

  @JsonKey(name: "longitude", defaultValue: "")
  String? longitude;

  @JsonKey(name: "updatedDt")
  late DateTime? updatedDate;

  @JsonKey(name: "name", defaultValue: "")
  String? name;

  @JsonKey(name: "mobileNo", defaultValue: "")
  String? mobileNo;

  FETrackingDataModel({
    this.empCode,
    this.latitude,
    this.longitude,
    this.updatedDate,
    this.name,
    this.mobileNo,
  });

  factory FETrackingDataModel.fromJson(Map<String, dynamic> json) =>
      _$FETrackingDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$FETrackingDataModelToJson(this);
}
