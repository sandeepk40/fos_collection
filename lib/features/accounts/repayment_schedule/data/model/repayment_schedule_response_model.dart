import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "repayment_schedule_response_model.g.dart";

@JsonSerializable()
class RepaymentScheduleResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data", defaultValue: [])
  late List<RepaymentSchedule>? repaymentSchedule;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  RepaymentScheduleResponseModel({
    required this.status,
    required this.repaymentSchedule,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RepaymentScheduleResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RepaymentScheduleResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentScheduleResponseModelToJson(this);
}

@JsonSerializable()
class RepaymentSchedule {
  @JsonKey(name: "installmentNo", defaultValue: 0)
  late int? installmentNo;

  @JsonKey(name: "installmentDate", defaultValue: "")
  late String? installmentDate;

  @JsonKey(name: "installmentAmount", defaultValue: 0.00)
  late double? installmentAmount;

  RepaymentSchedule(
      {this.installmentNo = 0,
      this.installmentDate = "",
      this.installmentAmount = 0.0});
  factory RepaymentSchedule.fromJson(Map<String, dynamic> json) =>
      _$RepaymentScheduleFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentScheduleToJson(this);
}
