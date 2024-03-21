import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "get_error_receipts_response_model.g.dart";

@JsonSerializable()
class GetErrorReceiptsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late ErrorReceipts data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  GetErrorReceiptsResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory GetErrorReceiptsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetErrorReceiptsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetErrorReceiptsResponseModelToJson(this);
}

@JsonSerializable()
class ErrorReceipts {
  @JsonKey(name: "cash", defaultValue: [])
  late List<ErrorReceiptsDetail>? cashList;

  @JsonKey(name: "dd", defaultValue: [])
  late List<ErrorReceiptsDetail>? ddList;

  @JsonKey(name: "cheque", defaultValue: [])
  late List<ErrorReceiptsDetail>? chequeList;

  ErrorReceipts({
    this.cashList,
    this.ddList,
    this.chequeList,
  });

  factory ErrorReceipts.fromJson(Map<String, dynamic> json) =>
      _$ErrorReceiptsFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorReceiptsToJson(this);
}

@JsonSerializable()
class ErrorReceiptsDetail {
  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;

  @JsonKey(name: "receiptDate")
  String? receiptDate;

  @JsonKey(name: "customerName", defaultValue: "")
  String? customerName;

  @JsonKey(name: "accountType", defaultValue: "")
  String? accountType;

  @JsonKey(name: "paymentMode", defaultValue: "")
  String? paymentMode;

  @JsonKey(name: "hpaNo", defaultValue: "")
  String? hpaNo;

  @JsonKey(name: "branch", defaultValue: "")
  String? branch;

  @JsonKey(name: "receiptAmount", defaultValue: 0.0)
  double? receiptAmount;

  ErrorReceiptsDetail(
      {this.receiptNo,
      this.paymentMode,
      this.receiptAmount,
      this.accountType,
      this.receiptDate,
      this.hpaNo,
      this.branch,
      this.customerName});

  factory ErrorReceiptsDetail.fromJson(Map<String, dynamic> json) =>
      _$ErrorReceiptsDetailFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorReceiptsDetailToJson(this);
}
