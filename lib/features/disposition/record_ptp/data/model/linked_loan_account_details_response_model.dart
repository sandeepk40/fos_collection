import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "linked_loan_account_details_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class LinkedLoanAccountDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late LinkedLoanAccountDetailsDataResponseModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  LinkedLoanAccountDetailsResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory LinkedLoanAccountDetailsResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$LinkedLoanAccountDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$LinkedLoanAccountDetailsResponseModelToJson(this);
}

@JsonSerializable()
class LinkedLoanAccountDetailsDataResponseModel {
  @JsonKey(name: "linkedLoanCount", defaultValue: 0)
  late int? linkedLoanCount;

  LinkedLoanAccountDetailsDataResponseModel({
    required this.linkedLoanCount,
  });

  factory LinkedLoanAccountDetailsDataResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$LinkedLoanAccountDetailsDataResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$LinkedLoanAccountDetailsDataResponseModelToJson(this);
}
