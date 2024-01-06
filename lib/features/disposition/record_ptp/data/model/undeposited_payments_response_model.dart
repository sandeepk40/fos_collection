import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "undeposited_payments_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class UnDepositedPaymentsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late UnDepositedPaymentsResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  UnDepositedPaymentsResponseModel(
      {required this.status,
      this.data,
      this.errorCode = "",
      this.errorResponse});

  factory UnDepositedPaymentsResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$UnDepositedPaymentsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UnDepositedPaymentsResponseModelToJson(this);
}

@JsonSerializable()
class UnDepositedPaymentsResponseData {
  @JsonKey(name: "undepositedpayments", defaultValue: [])
  late List<UnDepositedPayment>? unDepositedPaymentsList;

  UnDepositedPaymentsResponseData({this.unDepositedPaymentsList});

  factory UnDepositedPaymentsResponseData.fromJson(Map<String, dynamic> json) =>
      _$UnDepositedPaymentsResponseDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UnDepositedPaymentsResponseDataToJson(this);
}

@JsonSerializable()
class UnDepositedPayment {
  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;

  @JsonKey(name: "totalAmount", defaultValue: 0)
  late double? totalAmount;

  @JsonKey(name: "receiptAmount", defaultValue: 0)
  late double? receiptAmount;

  @JsonKey(name: "paymentMode", defaultValue: "")
  late String? paymentMode;

  @JsonKey(name: "batchStatus", defaultValue: "")
  late String? batchStatus;

  @JsonKey(name: "handOverStatus", defaultValue: "")
  late String? handOverStatus;

  @JsonKey(name: "receiptDate", defaultValue: "")
  late String? receiptDate;

  UnDepositedPayment(
      {this.hpaNo,
      this.receiptNo,
      this.totalAmount,
      this.receiptAmount,
      this.paymentMode,
      this.batchStatus,
      this.handOverStatus,
      this.receiptDate});

  factory UnDepositedPayment.fromJson(Map<String, dynamic> json) =>
      _$UnDepositedPaymentFromJson(json);

  Map<String, dynamic> toJson() => _$UnDepositedPaymentToJson(this);
}
