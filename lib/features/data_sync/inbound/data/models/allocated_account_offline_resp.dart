import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "allocated_account_offline_resp.g.dart";

@JsonSerializable()
class AllocatedAccountOfflineResp {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late AllocatedAccountOfflineData? offlineData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AllocatedAccountOfflineResp({
    required this.status,
    required this.offlineData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AllocatedAccountOfflineResp.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineRespFromJson(json);

  // Map<String, dynamic> toJson() => _$AllocatedAccountOfflineRespToJson(this);
}

@JsonSerializable()
class AllocatedAccountOfflineData {
  @JsonKey(name: "allocatedAccounts", defaultValue: [])
  late List<AllocatedAccountOfflineModel?>? allocatedAccounts;

  @JsonKey(name: "totalCount", defaultValue: 0)
  late int? totalCount;

  AllocatedAccountOfflineData({
    required this.allocatedAccounts,
    required this.totalCount,
  });

  factory AllocatedAccountOfflineData.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineDataFromJson(json);

  // Map<String, dynamic> toJson() => _$AllocatedAccountOfflineDataToJson(this);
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

  @JsonKey(name: "is3BrokenPTP", defaultValue: false)
  final bool? is3BrokenPTP;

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

  @JsonKey(name: "nextDueDay", defaultValue: "0")
  final String? nextDueDay;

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

  @JsonKey(name: "aic", defaultValue: 0.0)
  final double? aic;

  @JsonKey(name: "chequeReturnCharges", defaultValue: 0.0)
  final double? chequeReturnCharges;

  @JsonKey(name: "legalCharges", defaultValue: 0.0)
  final double? legalCharges;

  @JsonKey(name: "vehicleReleaseCharges", defaultValue: 0.0)
  final double? vehicleReleaseCharges;

  @JsonKey(name: "cashHandlingCharges", defaultValue: 0.0)
  final double? cashHandlingCharges;

  @JsonKey(name: "accountType", defaultValue: "")
  final String? accountType;

  @JsonKey(name: "vehicleRegNumber", defaultValue: "")
  final String? vehicleRegNumber;

  @JsonKey(name: "lineOfBusiness", defaultValue: "")
  final String? lineOfBusiness;

  @JsonKey(name: "contractStatus", defaultValue: "")
  final String? contractStatus;

  @JsonKey(name: "clusterId", defaultValue: "")
  final String? clusterId;

  @JsonKey(name: "customerEmail", defaultValue: "")
  final String? customerEmail;

  @JsonKey(name: "customerName", defaultValue: "")
  final String? customerName;

  @JsonKey(name: "repoStatus", defaultValue: "")
  final String? repoStatus;

  @JsonKey(name: "totalOverdue", defaultValue: 0.0)
  final double? totalOverdue;

  @JsonKey(name: "isIndivdual", defaultValue: false)
  final bool? isIndividual;

  @JsonKey(name: "entityName", defaultValue: "")
  final String? entityName;

  @JsonKey(name: "contactNumbers", defaultValue: [])
  final List<ContactNumberListModel>? contactNumberList;

  @JsonKey(name: "contactAddress", defaultValue: [])
  final List<ContactAddressListModel>? contactAddressList;

  // @JsonKey(name: "paymentHistory", defaultValue: [])
  // late List<PaymentHistoryOfflineModel>? paymentHistory;

  @JsonKey(name: "branchCode", defaultValue: "")
  late String? loanAccountBranchCode;

  @JsonKey(name: "isPTP", defaultValue: false)
  final bool? isPTP;

  @JsonKey(name: "isCycleDue", defaultValue: false)
  final bool? isCycleDue;

  @JsonKey(name: "ptpDate", defaultValue: "")
  final String? ptpDate;

  @JsonKey(name: "followupDate", defaultValue: "")
  final String? followupDate;

  @JsonKey(name: "vehicleDetails")
  final VehicleDetails? vehicleDetails;

  @JsonKey(name: "loanDetails")
  final LoanDetails? loanDetails;

  @JsonKey(name: "linkedLoanCount", defaultValue: 0)
  final int? linkedLoanCount;

  @JsonKey(name: "srVisitReqStat", defaultValue: "")
  final String? srVisitReqStat;

  @JsonKey(name: "srVisitStatusDspDate", defaultValue: "")
  final String? srVisitStatusDspDate;

  @JsonKey(name: "srVisitStatusExpDate", defaultValue: "")
  final String? srVisitStatusExpDate;

  @JsonKey(name: "nachOfflineStatus", defaultValue: "")
  late String? nachOfflineStatus;

  @JsonKey(name: "isRepaymentAboveTwoLakh", defaultValue: false)
  final bool? isRepaymentAboveTwoLakh;

  @JsonKey(name: "aum", defaultValue: 0.0)
  final double? aum;

  @JsonKey(name: "openingAgeing", defaultValue: 0)
  final int? openingAgeing;

  @JsonKey(name: "currentAgeing", defaultValue: 0)
  final int? currentAgeing;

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
      this.is3BrokenPTP,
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
      this.aic,
      this.accountType,
      this.chequeReturnCharges,
      this.vehicleReleaseCharges,
      this.cashHandlingCharges,
      this.legalCharges,
      this.vehicleRegNumber,
      this.lineOfBusiness,
      this.contractStatus,
      this.clusterId,
      this.customerEmail,
      this.customerName,
      this.repoStatus,
      this.totalOverdue,
      this.entityName,
      this.isIndividual,
      this.contactNumberList,
      this.contactAddressList,
      // this.paymentHistory,
      this.loanAccountBranchCode,
      this.isCycleDue,
      this.isPTP,
      this.ptpDate,
      this.followupDate,
      this.vehicleDetails,
      this.loanDetails,
      this.linkedLoanCount,
      this.srVisitReqStat,
      this.srVisitStatusDspDate,
      this.srVisitStatusExpDate,
      this.nachOfflineStatus,
      this.isRepaymentAboveTwoLakh,
      this.aum,this.currentAgeing,this.openingAgeing});

  factory AllocatedAccountOfflineModel.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountOfflineModelFromJson(json);

  // Map<String, dynamic> toJson() => _$AllocatedAccountOfflineModelToJson(this);
}

@JsonSerializable()
class ContactNumberListModel {
  @JsonKey(name: "primaryBorrowerContactNumberId", defaultValue: 0)
  final int? primaryBorrowerContactNumberId;

  @JsonKey(name: "primaryBorrowerContactNumberType", defaultValue: "")
  final String? primaryBorrowerContactNumberType;

  @JsonKey(name: "contactNumber", defaultValue: "")
  final String? contactNumber;

  @JsonKey(name: "invalidContactNumber", defaultValue: false)
  final bool? invalidContactNumber;

  @JsonKey(name: "isMobileNo", defaultValue: false)
  final bool? isMobileNo;

  @JsonKey(name: "isUnverified", defaultValue: false)
  final bool? isUnverified;

  ContactNumberListModel({
    this.primaryBorrowerContactNumberId,
    this.primaryBorrowerContactNumberType,
    this.contactNumber,
    this.invalidContactNumber,
    this.isMobileNo,
    this.isUnverified,
  });

  factory ContactNumberListModel.fromJson(Map<String, dynamic> json) =>
      _$ContactNumberListModelFromJson(json);

  // Map<String, dynamic> toJson() => _$ContactNumberListModelToJson(this);
}

@JsonSerializable()
class ContactAddressListModel {
  @JsonKey(name: "primaryBorrowerAddressId", defaultValue: 0)
  final int? primaryBorrowerAddressId;

  @JsonKey(name: "primaryBorrowerAddressType", defaultValue: "")
  final String? primaryBorrowerAddressType;

  @JsonKey(name: "addressLine1", defaultValue: "")
  final String? addressLine1;

  @JsonKey(name: "addressLine2", defaultValue: "")
  final String? addressLine2;

  @JsonKey(name: "addressLine3", defaultValue: "")
  final String? addressLine3;

  @JsonKey(name: "city", defaultValue: "")
  final String? city;

  @JsonKey(name: "state", defaultValue: "")
  final String? state;

  @JsonKey(name: "zipCode", defaultValue: "")
  final String? zipCode;

  @JsonKey(name: "invalidAddress", defaultValue: false)
  final bool? invalidAddress;

  ContactAddressListModel(
      {this.primaryBorrowerAddressId,
      this.primaryBorrowerAddressType,
      this.addressLine1,
      this.addressLine2,
      this.addressLine3,
      this.state,
      this.city,
      this.zipCode,
      this.invalidAddress});

  factory ContactAddressListModel.fromJson(Map<String, dynamic> json) =>
      _$ContactAddressListModelFromJson(json);

  // Map<String, dynamic> toJson() => _$ContactAddressListModelToJson(this);
}

// @JsonSerializable()
// class PaymentHistoryOfflineModel {
//   @JsonKey(name: "paymentId", defaultValue: 0)
//   late int? paymentId;
//
//   @JsonKey(name: "receiptNo", defaultValue: "")
//   late String? receiptNo;
//
//   @JsonKey(name: "amount", defaultValue: 0.00)
//   late double? amount;
//
//   @JsonKey(name: "date", defaultValue: "")
//   late String? paymentDate;
//
//   @JsonKey(name: "mode", defaultValue: "")
//   late String? paymentMode;
//
//   @JsonKey(name: "mobileNumber", defaultValue: "")
//   late String? mobileNo;
//
//   PaymentHistoryOfflineModel(
//       {this.receiptNo,
//       this.paymentMode,
//       this.mobileNo,
//       this.amount,
//       this.paymentDate});
//
//   factory PaymentHistoryOfflineModel.fromJson(Map<String, dynamic> json) =>
//       _$PaymentHistoryOfflineModelFromJson(json);
//
//   Map<String, dynamic> toJson() => _$PaymentHistoryOfflineModelToJson(this);
// }

@JsonSerializable()
class VehicleDetails {
  @JsonKey(name: "serialNumber", defaultValue: "")
  late String? serialNumber;
  @JsonKey(name: "vehicleMakeAndModel", defaultValue: "")
  late String? vehicleMakeAndModel;
  @JsonKey(name: "vehicleColour", defaultValue: "")
  late String? vehicleColour;

  VehicleDetails({
    this.serialNumber,
    this.vehicleMakeAndModel,
  });

  factory VehicleDetails.fromJson(Map<String, dynamic> json) =>
      _$VehicleDetailsFromJson(json);

  // Map<String, dynamic> toJson() => _$VehicleDetailsToJson(this);
}

@JsonSerializable()
class LoanDetails {
  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  late String? loanAccountNumber;
  @JsonKey(name: "nextInstallmentAmout", defaultValue: 0)
  late int? nextInstallmentAmout;

  LoanDetails({
    this.loanAccountNumber,
    this.nextInstallmentAmout,
  });

  factory LoanDetails.fromJson(Map<String, dynamic> json) =>
      _$LoanDetailsFromJson(json);

  // Map<String, dynamic> toJson() => _$LoanDetailsToJson(this);
}
