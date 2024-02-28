import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "config_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class ConfigResponseModel {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  List<ConfigResponseData>? data;
  @JsonKey(name: "errorCode")
  late String? errorCode;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ConfigResponseModel({
    this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ConfigResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ConfigResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConfigResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ConfigResponseData {
  @JsonKey(name: "configName")
  String? configName;
  @JsonKey(name: "configValues")
  List<ConfigResponseDataValue>? configValues;

  ConfigResponseData({
    this.configName,
    this.configValues,
  });

  factory ConfigResponseData.fromJson(Map<String, dynamic> json) =>
      _$ConfigResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ConfigResponseDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ConfigResponseDataValue {
  @JsonKey(name: "value")
  String? value;
  @JsonKey(name: "isChildPresent")
  bool? isChildPresent;
  @JsonKey(name: "children")
  List<ConfigResponseDataValue>? children;

  ConfigResponseDataValue({
    this.value,
    this.isChildPresent,
    this.children,
  });

  factory ConfigResponseDataValue.fromJson(Map<String, dynamic> json) =>
      _$ConfigResponseDataValueFromJson(json);

  Map<String, dynamic> toJson() => _$ConfigResponseDataValueToJson(this);
}
