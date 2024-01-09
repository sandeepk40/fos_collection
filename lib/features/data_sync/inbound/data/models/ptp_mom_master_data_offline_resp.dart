import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "ptp_mom_master_data_offline_resp.g.dart";

@JsonSerializable()
class PTPMOMMasterDataOfflineResp {
  @JsonKey(name: "status")
  late String? status;

  @JsonKey(name: "data")
  late List<DispositionDataOfflineModelResp>? dispositionData;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  PTPMOMMasterDataOfflineResp({
    required this.status,
    required this.dispositionData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PTPMOMMasterDataOfflineResp.fromJson(Map<String, dynamic> json) =>
      _$PTPMOMMasterDataOfflineRespFromJson(json);

  Map<String, dynamic> toJson() => _$PTPMOMMasterDataOfflineRespToJson(this);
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

  @JsonKey(name: "autoFollowupDays")
  late int? autoFollowupDays;

  @JsonKey(name: "autoFollowupUnpaid")
  late bool? autoFollowupUnpaid;

  @JsonKey(name: "autoFollowupMonthEnd")
  late bool? autoFollowupMonthEnd;

  @JsonKey(name: "enableSupervisorFlag")
  late bool? enableSupervisorFlag;

  SubDispositionDataOfflineModelResp({
    required this.name,
    required this.actionCode,
    required this.contactMode,
    required this.autoFollowupDays,
    required this.autoFollowupMonthEnd,
    required this.autoFollowupUnpaid,
    required this.enableSupervisorFlag,
  });

  factory SubDispositionDataOfflineModelResp.fromJson(
          Map<String, dynamic> json) =>
      _$SubDispositionDataOfflineModelRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SubDispositionDataOfflineModelRespToJson(this);
}
