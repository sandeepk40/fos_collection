import "package:json_annotation/json_annotation.dart";

import "package:network/endpoints/common/error_response.dart";

part "sme_allocated_account_resp_model.g.dart";

@JsonSerializable()
class SmeAllocatedAccountRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late SmeAllocatedAccountDataResp? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SmeAllocatedAccountRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SmeAllocatedAccountRespModel.fromJson(Map<String, dynamic> json) =>
      _$SmeAllocatedAccountRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$SmeAllocatedAccountRespModelToJson(this);
}

@JsonSerializable()
class SmeAllocatedAccountDataResp {
  @JsonKey(name: "accounts", defaultValue: [])
  late List<SmeAllocatedAccountModel>? allocatedAccounts;

  @JsonKey(name: "totalCount", defaultValue: 0)
  late int? totalCount;

  SmeAllocatedAccountDataResp({
    required this.allocatedAccounts,
    required this.totalCount,
  });

  factory SmeAllocatedAccountDataResp.fromJson(Map<String, dynamic> json) =>
      _$SmeAllocatedAccountDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$SmeAllocatedAccountDataRespToJson(this);
}

@JsonSerializable()
class SmeAllocatedAccountModel {
  @JsonKey(name: "name", defaultValue: "")
  final String? name;

  @JsonKey(name: "hpa", defaultValue: "")
  final String hpa;

  @JsonKey(name: "overDueDemand", defaultValue: "0")
  final String? overDueDemand;

  @JsonKey(name: "currentDueDemand", defaultValue: "0")
  final String? currentDueDemand;

  @JsonKey(name: "dueDate", defaultValue: "")
  final String? dueDate;

  @JsonKey(name: "openingDpd", defaultValue: "")
  final String? openingDpd;

  @JsonKey(name: "currentDpd", defaultValue: "")
  final String? currentDpd;

  @JsonKey(name: "contactNumber", defaultValue: "")
  final String? contactNumber;

  SmeAllocatedAccountModel(
      {required this.hpa,
      this.name,
      this.overDueDemand,
      this.currentDueDemand,
      this.dueDate,
      this.openingDpd,
      this.currentDpd,
      this.contactNumber});

  factory SmeAllocatedAccountModel.fromJson(Map<String, dynamic> json) =>
      _$SmeAllocatedAccountModelFromJson(json);

  Map<String, dynamic> toJson() => _$SmeAllocatedAccountModelToJson(this);
}
