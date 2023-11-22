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
  late List<PTPMOMCommonDataOfflineModelResp>? personContactedData;

  @JsonKey(name: "vehicleWith")
  late List<PTPMOMCommonDataOfflineModelResp>? vehicleWithData;

  @JsonKey(name: "proofOfVisit")
  late List<PTPMOMCommonDataOfflineModelResp>? proofOfVisitData;

  PTPMOMMasterDataOfflineDataResp(
      {required this.dispositionData,
      required this.personContactedData,
      required this.vehicleWithData,
      this.proofOfVisitData});

  factory PTPMOMMasterDataOfflineDataResp.fromJson(Map<String, dynamic> json) =>
      _$PTPMOMMasterDataOfflineDataRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PTPMOMMasterDataOfflineDataRespToJson(this);
}

@JsonSerializable()
class DispositionDataOfflineModelResp {
  @JsonKey(name: "name")
  late String? name;

  @JsonKey(name: "actionCode")
  late String? actionCode;

  @JsonKey(name: "subDisposition")
  late List<SubDispositionDataOfflineModelResp>? subDispositionData;

  DispositionDataOfflineModelResp({
    required this.name,
    required this.actionCode,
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

  @JsonKey(name: "actionCode")
  late String? actionCode;

  @JsonKey(name: "contactMode")
  late String? contactMode;

  SubDispositionDataOfflineModelResp({
    required this.name,
    required this.actionCode,
    required this.contactMode,
  });

  factory SubDispositionDataOfflineModelResp.fromJson(
          Map<String, dynamic> json) =>
      _$SubDispositionDataOfflineModelRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SubDispositionDataOfflineModelRespToJson(this);
}

@JsonSerializable()
class PTPMOMCommonDataOfflineModelResp {
  @JsonKey(name: "name")
  late String? name;

  PTPMOMCommonDataOfflineModelResp({
    required this.name,
  });

  factory PTPMOMCommonDataOfflineModelResp.fromJson(
          Map<String, dynamic> json) =>
      _$PTPMOMCommonDataOfflineModelRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PTPMOMCommonDataOfflineModelRespToJson(this);
}
