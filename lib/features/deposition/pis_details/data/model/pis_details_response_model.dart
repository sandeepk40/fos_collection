import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "pis_details_response_model.g.dart";

@JsonSerializable()
class PISDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late PISData? pisDetailsData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  PISDetailsResponseModel({
    required this.status,
    required this.pisDetailsData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PISDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PISDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PISDetailsResponseModelToJson(this);
}

@JsonSerializable()
class PISData {
  @JsonKey(name: "payInSlipNo", defaultValue: "")
  late String payInSlipNo;

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "pisCreationDate", defaultValue: "")
  late String? pisCreationDate;

  @JsonKey(name: "totalAmount", defaultValue: 0)
  late double? totalAmount;

  @JsonKey(name: "paymentMode", defaultValue: "")
  late String? paymentMode;

  @JsonKey(name: "placeOfDeposit", defaultValue: "")
  late String? placeOfDeposit;

  @JsonKey(name: "branch", defaultValue: "")
  late String? branch;

  @JsonKey(name: "branchName", defaultValue: "")
  late String? branchName;

  @JsonKey(name: "branchCode", defaultValue: "")
  late String? branchCode;

  @JsonKey(name: "imgSlip", defaultValue: "")
  late String? imgSlip;

  @JsonKey(name: "imgSlipName", defaultValue: "")
  late String? imgSlipName;

  @JsonKey(name: "reason", defaultValue: "")
  late String? reason;

  @JsonKey(name: "reasonType", defaultValue: "")
  String? reasonType;

  @JsonKey(name: "receiptDetails", defaultValue: [])
  List<ReceiptDetails>? receiptDetails;

  @JsonKey(name: "bankDetailsWithAckSlip", defaultValue: [])
  late List<BankDetailWithAckSlipModel>? bankDetailsWithAckSlipModel;

  @JsonKey(name: "isCashCollectedOffline", defaultValue: false)
  bool? isCashCollectedOffline;

  PISData({
    required this.payInSlipNo,
    this.status,
    this.totalAmount,
    this.imgSlip,
    this.imgSlipName,
    this.paymentMode,
    this.pisCreationDate,
    this.placeOfDeposit,
    this.branch,
    this.receiptDetails,
    this.reason,
    this.reasonType,
    this.bankDetailsWithAckSlipModel,
    this.branchName,
    this.branchCode,
    this.isCashCollectedOffline,
  });

  factory PISData.fromJson(Map<String, dynamic> json) =>
      _$PISDataFromJson(json);

  Map<String, dynamic> toJson() => _$PISDataToJson(this);
}

@JsonSerializable()
class ReceiptDetails {
  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;

  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  @JsonKey(name: "receiptAmount", defaultValue: 0)
  late double? receiptAmount;

  @JsonKey(name: "receiptDate", defaultValue: "")
  late String? receiptDate;

  @JsonKey(name: "accountType", defaultValue: "")
  late String? accountType;

  @JsonKey(name: "customerName", defaultValue: "")
  late String? customerName;

  @JsonKey(name: "branch", defaultValue: "")
  late String? branch;

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  ReceiptDetails(
      {this.hpaNo,
      this.accountType,
      this.receiptDate,
      this.customerName,
      this.branch,
      this.receiptAmount,
      this.receiptNo,
      this.status});

  factory ReceiptDetails.fromJson(Map<String, dynamic> json) =>
      _$ReceiptDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptDetailsToJson(this);
}

@JsonSerializable()
class BankDetailWithAckSlipModel {
  @JsonKey(name: "bankName", defaultValue: "")
  late String? bankName;

  @JsonKey(name: "bankCode", defaultValue: "")
  late String? bankCode;

  @JsonKey(name: "tcCode", defaultValue: "")
  late String? tcCode;

  @JsonKey(name: "acknowledgementSlip", defaultValue: "")
  late String? acknowledgementSlip;

  @JsonKey(name: "acknowledgementSlipName", defaultValue: "")
  late String? acknowledgementSlipName;

  BankDetailWithAckSlipModel({
    this.bankName,
    this.bankCode,
    this.tcCode,
    this.acknowledgementSlip,
    this.acknowledgementSlipName,
  });

  factory BankDetailWithAckSlipModel.fromJson(Map<String, dynamic> json) =>
      _$BankDetailWithAckSlipModelFromJson(json);

  Map<String, dynamic> toJson() => _$BankDetailWithAckSlipModelToJson(this);
}
