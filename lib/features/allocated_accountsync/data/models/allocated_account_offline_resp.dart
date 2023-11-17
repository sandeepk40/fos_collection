import "package:json_annotation/json_annotation.dart";

import "package:network/endpoints/common/error_response.dart";

part "allocated_account_offline_resp.g.dart";

@JsonSerializable()
class AllocatedAccountOfflineResp {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data", defaultValue: AllocatedAccountOfflineDataResp)
  late AllocatedAccountOfflineDataResp? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AllocatedAccountOfflineResp({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AllocatedAccountOfflineResp.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineRespFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountOfflineRespToJson(this);
}

@JsonSerializable()
class AllocatedAccountOfflineDataResp {
  @JsonKey(name: "allocatedAccounts", defaultValue: [])
  late List<AllocatedAccountOfflineModel> allocatedAccounts;

  @JsonKey(name: "totalCount", defaultValue: 0)
  late int? totalCount;

  AllocatedAccountOfflineDataResp({
    required this.allocatedAccounts,
    required this.totalCount,
  });

  factory AllocatedAccountOfflineDataResp.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineDataRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AllocatedAccountOfflineDataRespToJson(this);
}

@JsonSerializable()
class AllocatedAccountOfflineModel {
  @JsonKey(name: "firstName", defaultValue: "")
  final String firstName;

  @JsonKey(name: "middleName", defaultValue: "")
  final String? middleName;

  @JsonKey(name: "fatherName", defaultValue: "")
  final String? fatherName;

  @JsonKey(name: "lastName", defaultValue: "")
  final String lastName;

  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  final String loanAccountNumber;

  @JsonKey(name: "overdueDemand", defaultValue: 0.0)
  final double? overdueDemand;

  @JsonKey(name: "currentDemand", defaultValue: 0.0)
  final double? currentDemand;

  @JsonKey(name: "riskRating", defaultValue: "")
  final String riskRating;

  @JsonKey(name: "dueDate", defaultValue: "")
  final String? dueDate;

  @JsonKey(name: "openingDPD", defaultValue: "")
  final String? openingDPD;

  @JsonKey(name: "currentDPD", defaultValue: "")
  final String? currentDPD;

  @JsonKey(name: "badDebtDate", defaultValue: "")
  final String? badDebtDate;

  @JsonKey(name: "lastEMIDate", defaultValue: "")
  final String? lastEMIDate;

  @JsonKey(name: "accountStatus", defaultValue: "")
  final String accountStatus;

  @JsonKey(name: "openPTP", defaultValue: false)
  final bool? openPTP;

  @JsonKey(name: "brokenPTP", defaultValue: false)
  final bool? brokenPTP;

  @JsonKey(name: "allocationDate", defaultValue: "")
  final String? allocationDate;

  @JsonKey(name: "assetClassification-NPA", defaultValue: false)
  final bool? assetClassificationNPA;

  @JsonKey(name: "partiallyPaid", defaultValue: false)
  final bool? partiallyPaid;

  @JsonKey(name: "unpaidForThisMonth", defaultValue: false)
  final bool? unpaidForThisMonth;

  @JsonKey(name: "lastRecieptDate", defaultValue: "")
  final String? lastRecieptDate;

  @JsonKey(name: "nextDueDay", defaultValue: 0)
  final int? nextDueDay;

  @JsonKey(name: "ageing", defaultValue: 0)
  final int? ageing;

  @JsonKey(name: "paymentFrequency", defaultValue: "")
  final String? paymentFrequency;

  @JsonKey(name: "disposalLossDate", defaultValue: "")
  final String? disposalLossDate;

  @JsonKey(name: "TotalOutstanding", defaultValue: 0.0)
  final double? totalOutstanding;

  @JsonKey(name: "nachStatus", defaultValue: false)
  final bool? nachStatus;

  @JsonKey(name: "nonStarter", defaultValue: false)
  final bool? nonStarter;

  @JsonKey(name: "supervisorVisit", defaultValue: false)
  final bool? supervisorVisit;

  @JsonKey(name: "isPresettlementApproved", defaultValue: false)
  final bool? isPresettlementApproved;

  @JsonKey(name: "isSettlementApproved", defaultValue: false)
  final bool? isSettlementApproved;

  @JsonKey(name: "isCCReferred", defaultValue: false)
  final bool? isCCReferred;

  @JsonKey(name: "ccReferredDate", defaultValue: "")
  final String? ccReferredDate;

  @JsonKey(name: "30+6onBooks", defaultValue: false)
  final bool? thirtyPlusSixOnBooks;

  @JsonKey(name: "isFollowup", defaultValue: false)
  final bool? isFollowup;

  @JsonKey(name: "forwardFlow", defaultValue: false)
  final bool? forwardFlow;

  @JsonKey(name: "rollBack", defaultValue: false)
  final bool? rollBack;

  @JsonKey(name: "normalised", defaultValue: false)
  final bool? normalised;

  @JsonKey(name: "stabilised", defaultValue: false)
  final bool? stabilised;

  @JsonKey(name: "fullyPaid", defaultValue: false)
  final bool? fullyPaid;

  @JsonKey(name: "lastTwoMonthNoMovement", defaultValue: false)
  final bool? lastTwoMonthNoMovement;

  @JsonKey(name: "lastThreeMonthNoMovement", defaultValue: false)
  final bool? lastThreeMonthNoMovement;

  @JsonKey(name: "disposalLossAmount", defaultValue: 0.0)
  final double? disposalLossAmount;

  @JsonKey(name: "newAllocation", defaultValue: false)
  final bool? newAllocation;

  @JsonKey(name: "legalInitiated", defaultValue: false)
  final bool? legalInitiated;

  @JsonKey(name: "afc", defaultValue: false)
  final bool? afc;

  @JsonKey(name: "vehicleRegNumber", defaultValue: "")
  final String? vehicleRegNumber;

  AllocatedAccountOfflineModel(
      {required this.firstName,
      this.middleName,
      this.fatherName,
      required this.lastName,
      required this.loanAccountNumber,
      this.overdueDemand,
      this.currentDemand,
      required this.riskRating,
      this.dueDate,
      this.openingDPD,
      this.currentDPD,
      this.badDebtDate,
      this.lastEMIDate,
      required this.accountStatus,
      this.openPTP,
      this.brokenPTP,
      this.allocationDate,
      this.assetClassificationNPA,
      this.partiallyPaid,
      this.unpaidForThisMonth,
      this.lastRecieptDate,
      this.nextDueDay,
      this.ageing,
      this.paymentFrequency,
      this.disposalLossDate,
      this.totalOutstanding,
      this.nachStatus,
      this.nonStarter,
      this.supervisorVisit,
      this.isPresettlementApproved,
      this.isSettlementApproved,
      this.isCCReferred,
      this.ccReferredDate,
      this.thirtyPlusSixOnBooks,
      this.isFollowup,
      this.forwardFlow,
      this.rollBack,
      this.normalised,
      this.stabilised,
      this.fullyPaid,
      this.lastTwoMonthNoMovement,
      this.lastThreeMonthNoMovement,
      this.disposalLossAmount,
      this.newAllocation,
      this.legalInitiated,
      this.afc,
      this.vehicleRegNumber});

  factory AllocatedAccountOfflineModel.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineModelFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountOfflineModelToJson(this);
}
