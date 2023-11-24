import "package:json_annotation/json_annotation.dart";
part "record_ptp_mom_IdempotentId_req_model.g.dart";

@JsonSerializable()
class RecordPtpMomIdempotentIdRequestModel {
  late String requestType;

  RecordPtpMomIdempotentIdRequestModel({
    required this.requestType,
  });

  factory RecordPtpMomIdempotentIdRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpMomIdempotentIdRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpMomIdempotentIdRequestModelToJson(this);
}