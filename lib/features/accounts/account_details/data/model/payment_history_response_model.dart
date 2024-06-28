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

  @JsonKey(name: "natchStatus", defaultValue: "")
  late String? currentNACHMandateStatus;

  @JsonKey(name: "accountHolderName", defaultValue: "")
  late String? accountHolderName;

  @JsonKey(name: "accountNumber", defaultValue: "")
  late String? accountNumber;

  @JsonKey(name: "ifscCode", defaultValue: "")
  late String? ifscCode;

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

  PaymentHistoryData({
    this.hpaNo,
    this.paymentHistory,
    this.currentNACHMandateStatus,
    this.principalPlaceForBusiness,
    this.mahindraFinanceBranchAddress,
    this.branch,
    this.state,
    this.gstinnumber,
    this.accountHolderName,
    this.accountNumber,
    this.ifscCode,
  });

  factory PaymentHistoryData.fromJson(Map<String, dynamic> json) =>
      _$PaymentHistoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentHistoryDataToJson(this);
}

@JsonSerializable()
class TransactionType {
  @JsonKey(name: "transactionType", defaultValue: "")
  String name;

  @JsonKey(name: "insurance", defaultValue: "")
  String? insurance;

  @JsonKey(name: "transactionAmount", defaultValue: 0.0)
  double value;
  String? transactionErrorMessage;

  TransactionType(this.name, this.value, this.insurance,
      {this.transactionErrorMessage});

  factory TransactionType.fromJson(Map<String, dynamic> json) =>
      _$TransactionTypeFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionTypeToJson(this);
}

@JsonSerializable()
class DenominationEntity {
  @JsonKey(name: "denominationValue", defaultValue: "")
  String value = "";
  @JsonKey(name: "quantity", defaultValue: 0)
  int quantity = 0;
  @JsonKey(name: "amount", defaultValue: 0.0)
  double total = 0;
  DenominationEntity(this.value, this.quantity, this.total);

  factory DenominationEntity.fromJson(Map<String, dynamic> json) =>
      _$DenominationEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DenominationEntityToJson(this);
}

@JsonSerializable()
class PaymentsData {
  @JsonKey(name: "paymentId", defaultValue: 0)
  late int? paymentId;

  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;

  @JsonKey(name: "hdrKey", defaultValue: "")
  late String? receiptHeaderKey;

  @JsonKey(name: "refundAmount", defaultValue: "0.0")
  late String? refundAmount;

  @JsonKey(name: "amount", defaultValue: 0.00)
  late double? amount;

  @JsonKey(name: "date", defaultValue: "")
  late String? paymentDate;

  @JsonKey(name: "mode", defaultValue: "")
  late String? paymentMode;

  @JsonKey(name: "denomination", defaultValue: [])
  late List<DenominationEntity>? denominationList;

  @JsonKey(name: "mobileNumber", defaultValue: "")
  late String? mobileNo;

  @JsonKey(name: "instrumentNo", defaultValue: "")
  late String? instrumentNo;

  @JsonKey(name: "instrumentDate", defaultValue: "")
  late String? instrumentDate;

  @JsonKey(name: "ifscCode", defaultValue: "")
  late String? ifscCode;

  @JsonKey(name: "isReceiptPrintable", defaultValue: false)
  late bool? isReceiptPrintable;

  @JsonKey(name: "transactionDetails", defaultValue: [])
  late List<TransactionType>? transactionDetails;

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "hasError", defaultValue: false)
  late bool? hasError;

  PaymentsData(
      {this.paymentId,
      this.receiptNo,
      this.amount,
      this.paymentDate,
      this.paymentMode,
      this.denominationList,
      this.mobileNo,
      this.instrumentNo,
      this.instrumentDate,
      this.ifscCode,
      this.transactionDetails,
      this.receiptHeaderKey,
      this.isReceiptPrintable,
      this.status,
      this.hasError,
      this.refundAmount});

  factory PaymentsData.fromJson(Map<String, dynamic> json) =>
      _$PaymentsDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentsDataToJson(this);
}
