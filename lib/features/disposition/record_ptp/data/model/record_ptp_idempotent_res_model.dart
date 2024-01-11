import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "record_ptp_idempotent_res_model.g.dart";

@JsonSerializable(explicitToJson: true)
class RecordPtpIdempotentIdResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late RecordPtpIdempotentIdResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  RecordPtpIdempotentIdResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RecordPtpIdempotentIdResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$RecordPtpIdempotentIdResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RecordPtpIdempotentIdResponseModelToJson(this);
}

@JsonSerializable()
class RecordPtpIdempotentIdResponseData {
  @JsonKey(name: "idempotenetId", defaultValue: 0)
  int? idempotenetId;

  @JsonKey(name: "status", defaultValue: "")
  String? status;

  RecordPtpIdempotentIdResponseData({this.idempotenetId, this.status});

  factory RecordPtpIdempotentIdResponseData.fromJson(
          Map<String, dynamic> json) =>
      _$RecordPtpIdempotentIdResponseDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RecordPtpIdempotentIdResponseDataToJson(this);
}
