import "package:json_annotation/json_annotation.dart";
part "record_ptp_IdempotentId_req_model.g.dart";

@JsonSerializable()
class RecordPtpIdempotentIdRequestModel {
  late String requestType;

  RecordPtpIdempotentIdRequestModel({
    required this.requestType,
  });

  factory RecordPtpIdempotentIdRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpIdempotentIdRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpIdempotentIdRequestModelToJson(this);
}