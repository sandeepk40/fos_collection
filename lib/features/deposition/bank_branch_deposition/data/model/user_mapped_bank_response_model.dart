import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "user_mapped_bank_response_model.g.dart";

@JsonSerializable()
class UserMappedBankResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late UserMappedBankData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  UserMappedBankResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory UserMappedBankResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UserMappedBankResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserMappedBankResponseModelToJson(this);
}

@JsonSerializable()
class UserMappedBankData {
  @JsonKey(name: "bankDetails")
  late List<MappedBankDetail>? mappedBankDetails;

  UserMappedBankData({
    required this.mappedBankDetails,
  });

  factory UserMappedBankData.fromJson(Map<String, dynamic> json) =>
      _$UserMappedBankDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserMappedBankDataToJson(this);
}

@JsonSerializable()
class MappedBankDetail {
  @JsonKey(name: "branchName", defaultValue: "")
  late String branchName;

  @JsonKey(name: "branchKey", defaultValue: 0)
  late int? branchKey;

  @JsonKey(name: "tcCode", defaultValue: "")
  late String? tcCode;

  MappedBankDetail({
    required this.branchName,
    this.branchKey,
    this.tcCode,
  });

  factory MappedBankDetail.fromJson(Map<String, dynamic> json) =>
      _$MappedBankDetailFromJson(json);

  Map<String, dynamic> toJson() => _$MappedBankDetailToJson(this);
}
