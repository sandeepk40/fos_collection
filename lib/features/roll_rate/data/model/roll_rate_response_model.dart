import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "roll_rate_response_model.g.dart";

@JsonSerializable()
class RollRateResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late RollRateDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  RollRateResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RollRateResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RollRateResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RollRateResponseModelToJson(this);
}

@JsonSerializable()
class RollRateDataModel {
  @JsonKey(name: "contracts", defaultValue: [])
  List<RollRateData>? rollRateData;

  RollRateDataModel({
    this.rollRateData,
  });

  factory RollRateDataModel.fromJson(Map<String, dynamic> json) =>
      _$RollRateDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$RollRateDataModelToJson(this);
}

@JsonSerializable()
class RollRateData {
  @JsonKey(name: "parameter", defaultValue: "")
  String? parameter;
  @JsonKey(name: "noOfContracts", defaultValue: 0.0)
  num? noOfContracts;
  @JsonKey(name: "ageing", defaultValue: "")
  String? ageing;
  @JsonKey(name: "percentage", defaultValue: "")
  String? percentage;
  RollRateData(
      {this.parameter, this.noOfContracts, this.ageing, this.percentage});

  factory RollRateData.fromJson(Map<String, dynamic> json) =>
      _$RollRateDataFromJson(json);

  Map<String, dynamic> toJson() => _$RollRateDataToJson(this);
}
