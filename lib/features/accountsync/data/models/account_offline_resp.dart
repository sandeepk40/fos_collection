import "package:json_annotation/json_annotation.dart";

import "package:network/endpoints/common/error_response.dart";

part 'account_offline_resp.g.dart';

@JsonSerializable()
class AccountOfflineResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late AccountOfflineDataResp data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AccountOfflineResp({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AccountOfflineResp.fromJson(Map<String, dynamic> json) =>
      _$AccountOfflineRespFromJson(json);

  Map<String, dynamic> toJson() => _$AccountOfflineRespToJson(this);
}

@JsonSerializable()
class AccountOfflineDataResp {
  @JsonKey(name: "allocatedAccounts")
  late List<AccountOfflineModel> allocatedAccounts;

  @JsonKey(name: "totalCount")
  late int? totalCount;

  AccountOfflineDataResp({
    required this.allocatedAccounts,
    required this.totalCount,
  });

  factory AccountOfflineDataResp.fromJson(Map<String, dynamic> json) =>
      _$AccountOfflineDataRespFromJson(json);

  Map<String, dynamic> toJson() => _$AccountOfflineDataRespToJson(this);
}

@JsonSerializable()
class AccountOfflineModel {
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

  AccountOfflineModel({
    required this.firstName,
    required this.middleName,
    required this.fatherName,
    required this.lastName,
    required this.loanAccountNumber,
    required this.overdueDemand,
    required this.currentDemand,
    required this.riskRating,
    required this.dueDate,
    required this.openingDPD,
    required this.currentDPD,
    required this.badDebtDate,
    required this.lastEMIDate,
    required this.accountStatus,
    required this.openPTP,
    required this.brokenPTP,
    required this.allocationDate,
    required this.assetClassificationNPA,
    required this.partiallyPaid,
    required this.unpaidForThisMonth,
    required this.lastRecieptDate,
    required this.nextDueDay,
    required this.ageing,
    required this.paymentFrequency,
    required this.disposalLossDate,
    required this.totalOutstanding,
    required this.nachStatus,
    required this.nonStarter,
    required this.supervisorVisit,
    required this.isPresettlementApproved,
    required this.isSettlementApproved,
    required this.isCCReferred,
    required this.ccReferredDate,
    required this.thirtyPlusSixOnBooks,
    required this.isFollowup,
    required this.forwardFlow,
    required this.rollBack,
    required this.normalised,
    required this.stabilised,
    required this.fullyPaid,
    required this.lastTwoMonthNoMovement,
    required this.lastThreeMonthNoMovement,
    required this.disposalLossAmount,
  });

  factory AccountOfflineModel.fromJson(Map<String, dynamic> json) =>
      _$AccountOfflineModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccountOfflineModelToJson(this);
}
