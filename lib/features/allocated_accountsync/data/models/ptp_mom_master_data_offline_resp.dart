import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "ptp_mom_master_data_offline_resp.g.dart";

@JsonSerializable()
class PTPMOMMasterDataOfflineResp {
  @JsonKey(name: "status")
  late String? status;

  @JsonKey(name: "data")
  late PTPMOMMasterDataOfflineDataResp? data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  PTPMOMMasterDataOfflineResp({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PTPMOMMasterDataOfflineResp.fromJson(Map<String, dynamic> json) =>
      _$PTPMOMMasterDataOfflineRespFromJson(json);

  Map<String, dynamic> toJson() => _$PTPMOMMasterDataOfflineRespToJson(this);
}

@JsonSerializable()
class PTPMOMMasterDataOfflineDataResp {
  @JsonKey(name: "disposition")
  late List<DispositionDataOfflineModelResp>? dispositionData;

  @JsonKey(name: "personContacted")
  late List<PersonContactedDataOfflineModelResp>? personContactedData;

  @JsonKey(name: "vehicleWith")
  late List<PersonContactedDataOfflineModelResp>? vehicleWithData;

  PTPMOMMasterDataOfflineDataResp(
      {required this.dispositionData,
      required this.personContactedData,
      required this.vehicleWithData});

  factory PTPMOMMasterDataOfflineDataResp.fromJson(Map<String, dynamic> json) =>
      _$PTPMOMMasterDataOfflineDataRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PTPMOMMasterDataOfflineDataRespToJson(this);
}

@JsonSerializable()
class DispositionDataOfflineModelResp {
  @JsonKey(name: "name")
  late String? name;

  @JsonKey(name: "subDisposition")
  late List<SubDispositionDataOfflineModelResp>? subDispositionData;

  DispositionDataOfflineModelResp({
    required this.name,
    required this.subDispositionData,
  });

  factory DispositionDataOfflineModelResp.fromJson(Map<String, dynamic> json) =>
      _$DispositionDataOfflineModelRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DispositionDataOfflineModelRespToJson(this);
}

@JsonSerializable()
class SubDispositionDataOfflineModelResp {
  @JsonKey(name: "name")
  late String? name;

  @JsonKey(name: "contactMode")
  late String? contactMode;

  SubDispositionDataOfflineModelResp({
    required this.name,
    required this.contactMode,
  });

  factory SubDispositionDataOfflineModelResp.fromJson(
          Map<String, dynamic> json) =>
      _$SubDispositionDataOfflineModelRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SubDispositionDataOfflineModelRespToJson(this);
}

@JsonSerializable()
class PersonContactedDataOfflineModelResp {
  @JsonKey(name: "name")
  late String? name;

  PersonContactedDataOfflineModelResp({
    required this.name,
  });

  factory PersonContactedDataOfflineModelResp.fromJson(
          Map<String, dynamic> json) =>
      _$PersonContactedDataOfflineModelRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PersonContactedDataOfflineModelRespToJson(this);
}
