import "package:json_annotation/json_annotation.dart";
part "create_pay_in_slip_request_model.g.dart";

@JsonSerializable()
class CreatePayInSlipRequestModel {
  final String paymentMode;
  final List<int> paymentCollectionsIds;


  CreatePayInSlipRequestModel({
    required this.paymentMode,
    required this.paymentCollectionsIds,
  });

  factory CreatePayInSlipRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CreatePayInSlipRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePayInSlipRequestModelToJson(this);
}