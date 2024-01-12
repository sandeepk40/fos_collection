import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "collect_payment_res_model.g.dart";

@JsonSerializable(explicitToJson: true)
class CollectPaymentResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late CollectPaymentResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CollectPaymentResponseModel({required this.status, required this.data});

  factory CollectPaymentResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CollectPaymentResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CollectPaymentResponseModelToJson(this);
}

@JsonSerializable()
class CollectPaymentResponseData {
  @JsonKey(name: "message", defaultValue: "")
  String? message;

  CollectPaymentResponseData({this.message});

  factory CollectPaymentResponseData.fromJson(Map<String, dynamic> json) =>
      _$CollectPaymentResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$CollectPaymentResponseDataToJson(this);
}
