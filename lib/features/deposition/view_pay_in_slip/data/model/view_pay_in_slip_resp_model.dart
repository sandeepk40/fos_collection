import "dart:ffi";

import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "view_pay_in_slip_resp_model.g.dart";

@JsonSerializable()
class ViewPayInSlipRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late ViewPayInSlipDataResp? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ViewPayInSlipRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ViewPayInSlipRespModel.fromJson(Map<String, dynamic> json) =>
      _$ViewPayInSlipRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$ViewPayInSlipRespModelToJson(this);
}

@JsonSerializable()
class ViewPayInSlipDataResp {
  @JsonKey(name: "payInSlips", defaultValue: [])
  late List<ViewPayInSlipModel>? viewPayInSlips;

  ViewPayInSlipDataResp({
    required this.viewPayInSlips,
  });

  factory ViewPayInSlipDataResp.fromJson(Map<String, dynamic> json) =>
      _$ViewPayInSlipDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$ViewPayInSlipDataRespToJson(this);
}

@JsonSerializable()
class ViewPayInSlipModel {
  @JsonKey(name: "payInSlipNo", defaultValue: "")
  final String payInSlipNo;

  @JsonKey(name: "status", defaultValue: "")
  final String status;

  @JsonKey(name: "totalAmount", defaultValue: 0.0)
  final double? totalAmount;

  @JsonKey(name: "pisCreationDate", defaultValue: "")
  final String? pisCreationDate;

  @JsonKey(name: "pisUpdatedDate", defaultValue: "")
  final String? pisUpdatedDate;

  @JsonKey(name: "placeOfDeposit", defaultValue: "")
  final String? placeOfDeposit;

  @JsonKey(name: "payInSlipBankDetails", defaultValue: [])
  final List<PayInSlipBankDetailModel>? payInSlipBankDetails;

  @JsonKey(name: "reason", defaultValue: "")
  final String? reason;

  ViewPayInSlipModel({
    required this.payInSlipNo,
    required this.status,
    this.totalAmount,
    this.pisCreationDate,
    this.pisUpdatedDate,
    this.placeOfDeposit,
    this.payInSlipBankDetails,
    this.reason,
  });

  factory ViewPayInSlipModel.fromJson(Map<String, dynamic> json) =>
      _$ViewPayInSlipModelFromJson(json);

  Map<String, dynamic> toJson() => _$ViewPayInSlipModelToJson(this);
}

@JsonSerializable()
class PayInSlipBankDetailModel {
  @JsonKey(name: "branchCode", defaultValue: "")
  final String? branchCode;

  @JsonKey(name: "branchName", defaultValue: "")
  final String? branchName;

  @JsonKey(name: "tcCode", defaultValue: "")
  final String? tcCode;

  PayInSlipBankDetailModel({
    this.branchCode,
    this.branchName,
    this.tcCode,
  });

  factory PayInSlipBankDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PayInSlipBankDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$PayInSlipBankDetailModelToJson(this);
}
