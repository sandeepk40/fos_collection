import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "consumed_limit_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class ConsumedLimitResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late ConsumedLimitResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ConsumedLimitResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ConsumedLimitResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ConsumedLimitResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConsumedLimitResponseModelToJson(this);
}

@JsonSerializable()
class ConsumedLimitResponseData {
  @JsonKey(name: "totalConsumedLimit", defaultValue: "")
  String? totalConsumedLimit;

  ConsumedLimitResponseData({this.totalConsumedLimit});

  factory ConsumedLimitResponseData.fromJson(Map<String, dynamic> json) =>
      _$ConsumedLimitResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ConsumedLimitResponseDataToJson(this);
}
