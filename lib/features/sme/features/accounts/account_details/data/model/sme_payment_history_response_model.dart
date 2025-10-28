import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "sme_payment_history_response_model.g.dart";

@JsonSerializable()
class SmePaymentHistoryResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late PaymentHistoryData paymentHistoryData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  SmePaymentHistoryResponseModel({
    required this.status,
    required this.paymentHistoryData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SmePaymentHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SmePaymentHistoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SmePaymentHistoryResponseModelToJson(this);
}

@JsonSerializable()
class PaymentHistoryData {
  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  @JsonKey(name: "paymentHistory", defaultValue: [])
  late List<PaymentsData>? paymentHistory;

  PaymentHistoryData({
    this.hpaNo,
    this.paymentHistory,
  });

  factory PaymentHistoryData.fromJson(Map<String, dynamic> json) =>
      _$PaymentHistoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentHistoryDataToJson(this);
}

@JsonSerializable()
class PaymentsData {
  @JsonKey(name: "paymentId", defaultValue: 0)
  late int? paymentId;

  @JsonKey(name: "refundAmount", defaultValue: 0.0)
  late double? refundAmount;

  @JsonKey(name: "amount", defaultValue: 0.00)
  late double? amount;

  @JsonKey(name: "date", defaultValue: "")
  late String? paymentDate;

  PaymentsData(
      {this.paymentId, this.amount, this.paymentDate, this.refundAmount});

  factory PaymentsData.fromJson(Map<String, dynamic> json) =>
      _$PaymentsDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentsDataToJson(this);
}
