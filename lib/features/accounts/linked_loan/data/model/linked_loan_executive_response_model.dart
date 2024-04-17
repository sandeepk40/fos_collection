import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "linked_loan_executive_response_model.g.dart";

@JsonSerializable()
class LinkedLoanExecutiveResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data", defaultValue: [])
  late List<LinkedLoanExecutiveData> data;

  LinkedLoanExecutiveResponseModel({
    required this.status,
    this.errorCode = "",
    this.errorResponse,
  });

  factory LinkedLoanExecutiveResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$LinkedLoanExecutiveResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$LinkedLoanExecutiveResponseModelToJson(this);
}

@JsonSerializable()
class LinkedLoanExecutiveData {
  @JsonKey(name: "executiveName", defaultValue: "")
  late String? executiveName;

  @JsonKey(name: "executiveContactNumber", defaultValue: "")
  late String? executiveContactNumber;

  @JsonKey(name: "executiveSapCode", defaultValue: "")
  late String? executiveSapCode;

  LinkedLoanExecutiveData(
      {this.executiveName, this.executiveContactNumber, this.executiveSapCode});

  factory LinkedLoanExecutiveData.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanExecutiveDataFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanExecutiveDataToJson(this);
}
