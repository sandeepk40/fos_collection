import "package:json_annotation/json_annotation.dart";
part "create_pay_in_slip_request_model.g.dart";

@JsonSerializable(explicitToJson: true)
class CreatePayInSlipRequestModel {
  final String paymentMode;
  bool? isCashCollectedOffline;
  final List<PaymentCollections> paymentCollections;

  CreatePayInSlipRequestModel(
      {required this.paymentMode,
      required this.paymentCollections,
      this.isCashCollectedOffline});

  factory CreatePayInSlipRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CreatePayInSlipRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePayInSlipRequestModelToJson(this);
}

@JsonSerializable()
class PaymentCollections {
  final String receiptNo;
  final String? receiptDate;
  final double receiptAmount;
  final String? customerName;
  final String? accountType;
  final String? branch;
  final String? hpaNO;

  PaymentCollections(
      {required this.receiptNo,
      this.receiptDate,
      required this.receiptAmount,
      this.customerName,
      this.accountType,
      this.branch,
      required this.hpaNO});

  factory PaymentCollections.fromJson(Map<String, dynamic> json) =>
      _$PaymentCollectionsFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentCollectionsToJson(this);
}
