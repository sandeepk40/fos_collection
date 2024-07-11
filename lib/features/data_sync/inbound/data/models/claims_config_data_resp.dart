import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "claims_config_data_resp.g.dart";

@JsonSerializable(explicitToJson: true)
class ClaimsConfigDataResp {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  List<ClaimsConfigData>? data;
  @JsonKey(name: "errorCode")
  late String? errorCode;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ClaimsConfigDataResp({
    this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ClaimsConfigDataResp.fromJson(Map<String, dynamic> json) =>
      _$ClaimsConfigDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$ClaimsConfigDataRespToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ClaimsConfigData {
  @JsonKey(name: "configName")
  String? configName;
  @JsonKey(name: "configValues")
  List<ClaimsConfigDataValue>? configValues;

  ClaimsConfigData({
    this.configName,
    this.configValues,
  });

  factory ClaimsConfigData.fromJson(Map<String, dynamic> json) =>
      _$ClaimsConfigDataFromJson(json);

  Map<String, dynamic> toJson() => _$ClaimsConfigDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ClaimsConfigDataValue {
  @JsonKey(name: "value")
  String? value;
  @JsonKey(name: "isChildPresent")
  bool? isChildPresent;
  @JsonKey(name: "children")
  List<ClaimsConfigDataValue>? children;

  ClaimsConfigDataValue({
    this.value,
    this.isChildPresent,
    this.children,
  });

  factory ClaimsConfigDataValue.fromJson(Map<String, dynamic> json) =>
      _$ClaimsConfigDataValueFromJson(json);

  Map<String, dynamic> toJson() => _$ClaimsConfigDataValueToJson(this);
}
