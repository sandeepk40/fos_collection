import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "payment_history_response_model.g.dart";

@JsonSerializable()
class PaymentHistoryResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late List<PaymentHistoryData>? paymentHistoryData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  PaymentHistoryResponseModel({
    required this.status,
    required this.paymentHistoryData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PaymentHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentHistoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentHistoryResponseModelToJson(this);
}

@JsonSerializable()
class PaymentHistoryData {

  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  @JsonKey(name: "natchStatus", defaultValue: false)
  late bool? currentNACHMandateStatus;

  @JsonKey(name: "paymentHistory", defaultValue: [])
  late List<PaymentsData>? paymentHistory;

  @JsonKey(name: "principalPlaceForBusiness", defaultValue: "")
  late String? principalPlaceForBusiness;

  @JsonKey(name: "mahindraFinanceBranchAddress", defaultValue: "")
  late String? mahindraFinanceBranchAddress;

  @JsonKey(name: "branch", defaultValue: "")
  late String? branch;

  @JsonKey(name: "state", defaultValue: "")
  late String? state;


  @JsonKey(name: "gstinnumber", defaultValue: "")
  late String? gstinnumber;


  PaymentHistoryData({this.paymentHistory,this.currentNACHMandateStatus});

  factory PaymentHistoryData.fromJson(Map<String, dynamic> json) =>
      _$PaymentHistoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentHistoryDataToJson(this);
}

@JsonSerializable()
class PaymentsData {
  @JsonKey(name: "paymentId", defaultValue: 0)
  late int? paymentId;

  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;
  
  @JsonKey(name: "amount", defaultValue: 0.00)
  late double? amount;

  @JsonKey(name: "date", defaultValue: "")
  late String? paymentDate;

  @JsonKey(name: "mode", defaultValue: "")
  late String? paymentMode;

  @JsonKey(name: "mobileNumber", defaultValue: "")
  late String? mobileNo;

  @JsonKey(name: "instrumentNo", defaultValue: "")
  late String? instrumentNo;

  @JsonKey(name: "instrumentDate", defaultValue: "")
  late String? instrumentDate;

  @JsonKey(name: "ifscCode", defaultValue: "")
  late String? ifscCode;

  PaymentsData(
      {this.receiptNo,
      this.paymentMode,
      this.mobileNo,
      this.amount,
      this.paymentDate});

  factory PaymentsData.fromJson(Map<String, dynamic> json) =>
      _$PaymentsDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentsDataToJson(this);
}
