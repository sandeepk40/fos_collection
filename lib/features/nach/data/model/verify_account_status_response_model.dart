import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "verify_account_status_response_model.g.dart";

@JsonSerializable()
class VerifyAccountStatusResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late VerifyAccountStatusDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  VerifyAccountStatusResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory VerifyAccountStatusResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$VerifyAccountStatusResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$VerifyAccountStatusResponseModelToJson(this);
}

@JsonSerializable()
class VerifyAccountStatusDataModel {
  @JsonKey(name: "statusAsPerSource", defaultValue: "")
  String? statusAsPerSource;

  @JsonKey(name: "accountNumber", defaultValue: "")
  String? accountNumber;

  @JsonKey(name: "accountName", defaultValue: "")
  String? accountName;

  @JsonKey(name: "score", defaultValue: 0.0)
  double? score;

  @JsonKey(name: "result", defaultValue: false)
  bool? result;

  @JsonKey(name: "errorMessage", defaultValue: "")
  String? errorMessage;

  VerifyAccountStatusDataModel(
      {this.statusAsPerSource,
      this.accountNumber,
      this.accountName,
      this.score,
      this.result});

  factory VerifyAccountStatusDataModel.fromJson(Map<String, dynamic> json) =>
      _$VerifyAccountStatusDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyAccountStatusDataModelToJson(this);
}
