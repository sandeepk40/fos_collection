import "package:json_annotation/json_annotation.dart";
part "report_error_request_model.g.dart";

@JsonSerializable()
class ReportErrRequestModel {
  final List<String> receiptNo;

  ReportErrRequestModel({
    required this.receiptNo,
  });

  factory ReportErrRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ReportErrRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportErrRequestModelToJson(this);
}
