import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "create_pay_in_slip_response_model.g.dart";

@JsonSerializable()
class CreatePayInSlipResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late Data data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  CreatePayInSlipResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory CreatePayInSlipResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CreatePayInSlipResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePayInSlipResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "message", defaultValue: "")
  late String? message;

  @JsonKey(name: "payInSlipNo", defaultValue: [])
  late List<String>? payInSlipNo;

  Data({this.message, this.payInSlipNo});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
