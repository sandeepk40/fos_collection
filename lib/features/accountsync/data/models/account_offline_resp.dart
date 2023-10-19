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
  late String totalCount;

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
  late String firstName;

  @JsonKey(name: "middleName")
  late String middleName;

  @JsonKey(name: "fatherName")
  late String fatherName;

  @JsonKey(name: "lastName")
  late String lastName;

  @JsonKey(name: "loanAccountNumber")
  late String loanAccountNumber;

  @JsonKey(name: "overdueDemand")
  late String overdueDemand;

  @JsonKey(name: "Current Demand")
  late String currentDemand;

  @JsonKey(name: "riskRating")
  late String riskRating;

  @JsonKey(name: "dueDate")
  late String dueDate;

  @JsonKey(name: "openingDPD")
  late String openingDPD;

  @JsonKey(name: "currentDPD")
  late String currentDPD;

  @JsonKey(name: "badDebtDate")
  late String badDebtDate;

  @JsonKey(name: "lastEMIDate")
  late String lastEMIDate;

  @JsonKey(name: "isCCReferred")
  late String isCCReferred;

  @JsonKey(name: "accountStatus")
  late String accountStatus;

  @JsonKey(name: "openPTP")
  late bool openPTP;

  @JsonKey(name: "brokenPTP")
  late bool brokenPTP;

  @JsonKey(name: "allocationDate")
  late String allocationDate;

  @JsonKey(name: "assetClassification-NPA")
  late bool assetClassificationNPA;

  @JsonKey(name: "partiallyPaid")
  late bool partiallyPaid;

  @JsonKey(name: "unpaidForThisMonth")
  late bool unpaidForThisMonth;

  @JsonKey(name: "lastRecieptDate")
  late String lastRecieptDate;

  @JsonKey(name: "nextDueDay")
  late String nextDueDay;

  @JsonKey(name: "ageing")
  late String ageing;

  @JsonKey(name: "paymentFrequency")
  late String paymentFrequency;

  @JsonKey(name: "disposalLossDate")
  late String disposalLossDate;

  @JsonKey(name: "TotalOutstanding")
  late String totalOutstanding;

  @JsonKey(name: "nachStatus")
  late bool nachStatus;

  @JsonKey(name: "nonStarter")
  late bool nonStarter;

  @JsonKey(name: "supervisorVisit")
  late bool supervisorVisit;

  @JsonKey(name: "isPresettlementApproved")
  late bool isPresettlementApproved;

  @JsonKey(name: "isSettlementApproved")
  late bool isSettlementApproved;

  @JsonKey(name: "ccReferred")
  late bool ccReferred;

  @JsonKey(name: "ccReferredDate")
  late String ccReferredDate;

  @JsonKey(name: "30+6onBooks")
  late bool thirtyPlusSixOnBooks;

  @JsonKey(name: "isFollowup")
  late bool isFollowup;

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
    required this.isCCReferred,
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
    required this.ccReferred,
    required this.ccReferredDate,
    required this.thirtyPlusSixOnBooks,
    required this.isFollowup,
  });

  factory AccountOfflineModel.fromJson(Map<String, dynamic> json) =>
      _$AccountOfflineModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccountOfflineModelToJson(this);
}
