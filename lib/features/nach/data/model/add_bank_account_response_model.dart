import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "add_bank_account_response_model.g.dart";

@JsonSerializable()
class AddBankAccountResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late AddBankAccountDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AddBankAccountResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AddBankAccountResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddBankAccountResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddBankAccountResponseModelToJson(this);
}

@JsonSerializable()
class AddBankAccountDataModel {
  @JsonKey(name: "status", defaultValue: "")
  String? message;

  AddBankAccountDataModel({this.message});

  factory AddBankAccountDataModel.fromJson(Map<String, dynamic> json) =>
      _$AddBankAccountDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddBankAccountDataModelToJson(this);
}
