import "package:json_annotation/json_annotation.dart";
part "record_ptp_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class RecordPtpResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late RecordPtpMomResponseData? recordPtpMomResponseData;

  RecordPtpResponseModel(
      {required this.status, required this.recordPtpMomResponseData});

  factory RecordPtpResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpResponseModelToJson(this);
}

@JsonSerializable()
class RecordPtpMomResponseData {
  @JsonKey(name: "message", defaultValue: "")
  String? message;

  RecordPtpMomResponseData({this.message});

  factory RecordPtpMomResponseData.fromJson(Map<String, dynamic> json) =>
      _$RecordPtpMomResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPtpMomResponseDataToJson(this);
}
