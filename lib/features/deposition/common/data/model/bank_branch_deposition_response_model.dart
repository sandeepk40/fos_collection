import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "bank_branch_deposition_response_model.g.dart";

@JsonSerializable()
class BankBranchDepositionResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  BankBranchDepositionResponseModel({
    required this.status,
    this.errorCode = "",
    this.errorResponse,
  });

  factory BankBranchDepositionResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$BankBranchDepositionResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$BankBranchDepositionResponseModelToJson(this);
}
