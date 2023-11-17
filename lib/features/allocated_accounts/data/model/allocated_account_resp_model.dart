import "package:json_annotation/json_annotation.dart";

import "package:network/endpoints/common/error_response.dart";

part "allocated_account_resp_model.g.dart";

@JsonSerializable()
class AllocatedAccountRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data", defaultValue: List<dynamic>)
  late AllocatedAccountDataResp? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AllocatedAccountRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AllocatedAccountRespModel.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountRespModelToJson(this);
}

@JsonSerializable()
class AllocatedAccountDataResp {
  @JsonKey(name: "allocatedAccounts", defaultValue: [])
  late List<AllocatedAccountModel>? allocatedAccounts;

  @JsonKey(name: "totalCount", defaultValue: 0)
  late int? totalCount;

  AllocatedAccountDataResp({
    required this.allocatedAccounts,
    required this.totalCount,
  });

  factory AllocatedAccountDataResp.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountDataRespToJson(this);
}

@JsonSerializable()
class AllocatedAccountModel {
  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  final String loanAccountNumber;

  @JsonKey(name: "firstName", defaultValue: "")
  final String? firstName;

  @JsonKey(name: "middleName", defaultValue: "")
  final String? middleName;

  @JsonKey(name: "fatherName", defaultValue: "")
  final String? fatherName;

  @JsonKey(name: "lastName", defaultValue: "")
  final String? lastName;

  @JsonKey(name: "overdueDemand", defaultValue: 0.0)
  final double? overdueDemand;

  @JsonKey(name: "currentDemand", defaultValue: 0.0)
  final double? currentDemand;

  @JsonKey(name: "riskRating", defaultValue: "")
  final String? riskRating;

  @JsonKey(name: "openingDPD", defaultValue: "")
  final String? openingDPD;

  @JsonKey(name: "isCCReferred", defaultValue: false)
  final bool? isCCReferred;

  @JsonKey(name: "dueDate", defaultValue: "")
  final String? dueDate;

  @JsonKey(name: "badDebtDate", defaultValue: "")
  final String? badDebtDate;

  @JsonKey(name: "lastEMIDate", defaultValue: "")
  final String? lastEMIDate;

  @JsonKey(name: "disposalLossAmount", defaultValue: 0.0)
  final double? disposalLossAmount;

  @JsonKey(name: "dlDate", defaultValue: "")
  final String? dlDate;

  @JsonKey(name: "currentDPD", defaultValue: "")
  final String? currentDPD;

  @JsonKey(name: "accountStatus", defaultValue: "")
  final String? accountStatus;

  @JsonKey(name: "disposalLossDate", defaultValue: "")
  final String? disposalLossDate;

  AllocatedAccountModel({
    required this.loanAccountNumber,
    required this.firstName,
    required this.middleName,
    required this.fatherName,
    required this.lastName,
    required this.accountStatus,
    required this.overdueDemand,
    required this.currentDemand,
    required this.riskRating,
    required this.openingDPD,
    required this.currentDPD,
    required this.isCCReferred,
    required this.dueDate,
    required this.badDebtDate,
    required this.lastEMIDate,
    required this.dlDate,
    required this.disposalLossAmount,
    required this.disposalLossDate,
  });

  factory AllocatedAccountModel.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountModelFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountModelToJson(this);
}
