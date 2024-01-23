import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "ptp_mom_history_res_model.g.dart";

@JsonSerializable()
class PtpMomHistoryRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late PtpMomHistoryDataResp? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  PtpMomHistoryRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PtpMomHistoryRespModel.fromJson(Map<String, dynamic> json) =>
      _$PtpMomHistoryRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$PtpMomHistoryRespModelToJson(this);
}

@JsonSerializable()
class PtpMomHistoryDataResp {

  @JsonKey(name: "payInSlips", defaultValue: [])
  late List<PtpMomHistoryModel>? viewPayInSlips;

  PtpMomHistoryDataResp(this.viewPayInSlips);

  factory PtpMomHistoryDataResp.fromJson(Map<String, dynamic> json) =>
      _$PtpMomHistoryDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$PtpMomHistoryDataRespToJson(this);

}

@JsonSerializable()
class PtpMomHistoryModel {
  @JsonKey(name: "status", defaultValue: "")
  final String status;

  PtpMomHistoryModel({required this.status});

  factory PtpMomHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$PtpMomHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$PtpMomHistoryModelToJson(this);

}
