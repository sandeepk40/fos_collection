import "package:json_annotation/json_annotation.dart";
part "rectify_pis_request_model.g.dart";

@JsonSerializable()
class RectifyPisRequestModel {
  final String pisNo;
  final String accountType;
  final String paymentMode;
  final String reason;
  final String reasonType;

  RectifyPisRequestModel(
      {required this.pisNo,
      required this.accountType,
      required this.paymentMode,
      required this.reason,
      required this.reasonType});

  factory RectifyPisRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RectifyPisRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RectifyPisRequestModelToJson(this);
}
