import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "record_ptp_mom_response_model.g.dart";

@JsonSerializable()
class RecordPtpMomResponseModel {

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  RecordPtpMomResponseModel({
    required this.status,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RecordPtpMomResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpMomResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpMomResponseModelToJson(this);
}