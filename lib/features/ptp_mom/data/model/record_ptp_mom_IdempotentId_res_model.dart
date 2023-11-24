import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "record_ptp_mom_IdempotentId_res_model.g.dart";

@JsonSerializable()
class RecordPtpMomIdempotentIdResponseModel {

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late RecordPtpMomIdempotentIdResponseData data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  RecordPtpMomIdempotentIdResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RecordPtpMomIdempotentIdResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpMomIdempotentIdResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpMomIdempotentIdResponseModelToJson(this);
}

@JsonSerializable()
class RecordPtpMomIdempotentIdResponseData {

  String? idempotenetId;
  String? status;

  RecordPtpMomIdempotentIdResponseData({this.idempotenetId, this.status});

  factory RecordPtpMomIdempotentIdResponseData.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpMomIdempotentIdResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpMomIdempotentIdResponseDataToJson(this);
}