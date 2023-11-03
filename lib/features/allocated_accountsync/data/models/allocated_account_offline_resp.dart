import "package:json_annotation/json_annotation.dart";

import "package:network/endpoints/common/error_response.dart";

part 'allocated_account_offline_resp.g.dart';

@JsonSerializable()
class AllocatedAccountOfflineResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late AllocatedAccountOfflineDataResp? data;

  @JsonKey(name: "errorCode")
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
  @JsonKey(name: "allocatedAccounts")
  late List<AllocatedAccountOfflineModel> allocatedAccounts;

  @JsonKey(name: "totalCount")
  late int? totalCount;

  AllocatedAccountOfflineDataResp({
    required this.allocatedAccounts,
    required this.totalCount,
  });

  factory AllocatedAccountOfflineDataResp.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountOfflineDataRespToJson(this);
}

@JsonSerializable()
class AllocatedAccountOfflineModel {
  @JsonKey(name: "firstName")
  final String firstName;

  @JsonKey(name: "middleName")
  final String? middleName;

  @JsonKey(name: "fatherName")
  final String? fatherName;

  @JsonKey(name: "lastName")
  final String lastName;

  @JsonKey(name: "loanAccountNumber")
  final String loanAccountNumber;

  @JsonKey(name: "overdueDemand")
  final double? overdueDemand;

  @JsonKey(name: "currentDemand")
  final double? currentDemand;

  @JsonKey(name: "riskRating")
  final String riskRating;

  @JsonKey(name: "dueDate")
  final String? dueDate;

  @JsonKey(name: "openingDPD")
  final String? openingDPD;

  @JsonKey(name: "currentDPD")
  final String? currentDPD;

  @JsonKey(name: "badDebtDate")
  final String? badDebtDate;

  @JsonKey(name: "lastEMIDate")
  final String? lastEMIDate;

  @JsonKey(name: "accountStatus")
  final String accountStatus;

  @JsonKey(name: "openPTP")
  final bool? openPTP;

  @JsonKey(name: "brokenPTP")
  final bool? brokenPTP;

  @JsonKey(name: "allocationDate")
  final String? allocationDate;

  @JsonKey(name: "assetClassification-NPA")
  final bool? assetClassificationNPA;

  @JsonKey(name: "partiallyPaid")
  final bool? partiallyPaid;

  @JsonKey(name: "unpaidForThisMonth")
  final bool? unpaidForThisMonth;

  @JsonKey(name: "lastRecieptDate")
  final String? lastRecieptDate;

  @JsonKey(name: "nextDueDay")
  final int? nextDueDay;

  @JsonKey(name: "ageing")
  final int? ageing;

  @JsonKey(name: "paymentFrequency")
  final String? paymentFrequency;

  @JsonKey(name: "disposalLossDate")
  final String? disposalLossDate;

  @JsonKey(name: "TotalOutstanding")
  final double? totalOutstanding;

  @JsonKey(name: "nachStatus")
  final bool? nachStatus;

  @JsonKey(name: "nonStarter")
  final bool? nonStarter;

  @JsonKey(name: "supervisorVisit")
  final bool? supervisorVisit;

  @JsonKey(name: "isPresettlementApproved")
  final bool? isPresettlementApproved;

  @JsonKey(name: "isSettlementApproved")
  final bool? isSettlementApproved;

  @JsonKey(name: "isCCReferred")
  final bool? isCCReferred;

  @JsonKey(name: "ccReferredDate")
  final String? ccReferredDate;

  @JsonKey(name: "30+6onBooks")
  final bool? thirtyPlusSixOnBooks;

  @JsonKey(name: "isFollowup")
  final bool? isFollowup;

  @JsonKey(name: "forwardFlow")
  final bool? forwardFlow;

  @JsonKey(name: "rollBack")
  final bool? rollBack;

  @JsonKey(name: "normalised")
  final bool? normalised;

  @JsonKey(name: "stabilised")
  final bool? stabilised;

  @JsonKey(name: "fullyPaid")
  final bool? fullyPaid;

  @JsonKey(name: "lastTwoMonthNoMovement")
  final bool? lastTwoMonthNoMovement;

  @JsonKey(name: "lastThreeMonthNoMovement")
  final bool? lastThreeMonthNoMovement;

  @JsonKey(name: "disposalLossAmount")
  final double? disposalLossAmount;

  @JsonKey(name: "newAllocation")
  final bool? newAllocation;

  @JsonKey(name: "legalInitiated")
  final bool? legalInitiated;

  @JsonKey(name: "afc")
  final bool? afc;

  @JsonKey(name: "vehicleRegNumber")
  final String? vehicleRegNumber;

  AllocatedAccountOfflineModel({
    required this.firstName,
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
    this.vehicleRegNumber
  });

  factory AllocatedAccountOfflineModel.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineModelFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountOfflineModelToJson(this);
}
