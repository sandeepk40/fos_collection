import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "participating_bank_list_response_model.g.dart";

@JsonSerializable()
class ParticipatingBankListResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late String? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ParticipatingBankListResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ParticipatingBankListResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$ParticipatingBankListResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ParticipatingBankListResponseModelToJson(this);
}
