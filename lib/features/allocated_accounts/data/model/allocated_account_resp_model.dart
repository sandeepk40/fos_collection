import "package:json_annotation/json_annotation.dart";

import "package:network/endpoints/common/error_response.dart";

part 'allocated_account_resp_model.g.dart';

@JsonSerializable()
class AllocatedAccountRespModel {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late AllocatedAccountDataResp data;

  @JsonKey(name: "errorCode")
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
  @JsonKey(name: "allocatedAccounts")
  late List<AllocatedAccountModel> allocatedAccounts;

  @JsonKey(name: "totalCount")
  late String? totalCount;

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
  @JsonKey(name: "loanAccountNumber")
  final String loanAccountNumber;

  @JsonKey(name: "firstName")
  final String? firstName;

  @JsonKey(name: "middleName")
  final String? middleName;

  @JsonKey(name: "fatherName")
  final String? fatherName;

  @JsonKey(name: "lastName")
  final String lastName;

  @JsonKey(name: "overdueDemand")
  final String? overdueDemand;

  @JsonKey(name: "Current Demand")
  final String? currentDemand;

  @JsonKey(name: "riskRating")
  final String riskRating;

  @JsonKey(name: "openingDPD")
  final String? openingDPD;

  @JsonKey(name: "isCCReferred")
  final bool? isCCReferred;

  @JsonKey(name: "dueDate")
  final String? dueDate;

  @JsonKey(name: "badDebtDate")
  final String? badDebtDate;

  @JsonKey(name: "lastEMIDate")
  final String? lastEMIDate;

  @JsonKey(name: "disposalLossAmount")
  final String? disposalLossAmount;

  @JsonKey(name: "dlDate")
  final String? dlDate;

  @JsonKey(name: "currentDPD")
  final String? currentDPD;

  @JsonKey(name: "accountStatus")
  final String? accountStatus;

  @JsonKey(name: "disposalLossDate")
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
