import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "ptp_mom_config_collections_data_response.g.dart";

@JsonSerializable()
class PTPMOMConfigCollectionsDataResp {
  @JsonKey(name: "status")
  late String? status;

  @JsonKey(name: "data")
  late ConfigurationsDataResp? data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  PTPMOMConfigCollectionsDataResp({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PTPMOMConfigCollectionsDataResp.fromJson(Map<String, dynamic> json) =>
      _$PTPMOMConfigCollectionsDataRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PTPMOMConfigCollectionsDataRespToJson(this);
}

@JsonSerializable()
class ConfigurationsDataResp {
  @JsonKey(name: "configs")
  late List<ConfigurationsResponseList>? configList;

  ConfigurationsDataResp({
    required this.configList,
  });
  factory ConfigurationsDataResp.fromJson(Map<String, dynamic> json) =>
      _$ConfigurationsDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$ConfigurationsDataRespToJson(this);
}

@JsonSerializable()
class ConfigurationsResponseList {
  @JsonKey(name: "configName")
  late String? configName;

  @JsonKey(name: "configValues")
  late List<String>? configValues;

  ConfigurationsResponseList({
    required this.configName,
    required this.configValues,
  });

  factory ConfigurationsResponseList.fromJson(Map<String, dynamic> json) =>
      _$ConfigurationsResponseListFromJson(json);

  Map<String, dynamic> toJson() => _$ConfigurationsResponseListToJson(this);
}
