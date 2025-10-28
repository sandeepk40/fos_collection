import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "sme_account_details_response_model.g.dart";

@JsonSerializable()
class SmeAccountDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late AccountData? accountData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SmeAccountDetailsResponseModel({
    required this.status,
    required this.accountData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SmeAccountDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SmeAccountDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SmeAccountDetailsResponseModelToJson(this);
}

@JsonSerializable()
class AccountData {
  @JsonKey(name: "smeAccountDetails")
  SmeAccountDetails? smeAccountDetails;

  @JsonKey(name: "smeCustomerDetails")
  SmeCustomerDetails? smeCustomerDetails;

  @JsonKey(name: "smeLoanDetails")
  SmeLoanPerformance? smeLoanPerformance;

  AccountData(
      {this.smeAccountDetails,
      this.smeCustomerDetails,
      this.smeLoanPerformance});

  factory AccountData.fromJson(Map<String, dynamic> json) =>
      _$AccountDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDataToJson(this);
}

@JsonSerializable()
class SmeAccountDetails {
  @JsonKey(name: "smeAccountId")
  int? smeAccountId;

  @JsonKey(name: "allocatedUser", defaultValue: "")
  String? allocatedUser;

  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  String? loanAccountNumber;

  @JsonKey(name: "clusterIdHostCif", defaultValue: "")
  String? clusterIdHostCif;

  @JsonKey(name: "borrowerConstitution", defaultValue: "")
  String? borrowerConstitution;

  @JsonKey(name: "borrowerEntityName", defaultValue: "")
  String? borrowerEntityName;

  @JsonKey(name: "lineOfBusiness", defaultValue: "")
  String? lineOfBusiness;

  @JsonKey(name: "contractType", defaultValue: "")
  String? contractType;

  @JsonKey(name: "loanDate", defaultValue: "")
  String? loanDate;

  @JsonKey(name: "loanAmount")
  int? loanAmount;

  @JsonKey(name: "numberOfInstallments", defaultValue: "0")
  String? numberOfInstallments;

  @JsonKey(name: "frequency", defaultValue: "0")
  String? frequency;

  @JsonKey(name: "installmentAmount")
  int? installmentAmount;

  @JsonKey(name: "nextInstallmentAmount")
  int? nextInstallmentAmount;

  @JsonKey(name: "nextInstallmentDate", defaultValue: "")
  String? nextInstallmentDate;

  @JsonKey(name: "borrowerClusterId", defaultValue: "")
  String? borrowerClusterId;

  @JsonKey(name: "aumAssetUnderManagement", defaultValue: "")
  String? aumAssetUnderManagement;

  @JsonKey(name: "contractStatus", defaultValue: "")
  String? contractStatus;

  @JsonKey(name: "peakAgeing", defaultValue: "0")
  String? peakAgeing;

  @JsonKey(name: "dueDay", defaultValue: "")
  String? dueDay;

  @JsonKey(name: "npaCategory", defaultValue: "")
  String? npaCategory;

  @JsonKey(name: "totalOverdueAmount", defaultValue: "0")
  String? totalOverdueAmount;

  @JsonKey(name: "dueDate", defaultValue: "")
  String? dueDate;

  @JsonKey(name: "borrowerMobileNumber", defaultValue: "")
  String? borrowerMobileNumber;

  @JsonKey(name: "overdueDemand", defaultValue: "0")
  String? overdueDemand;

  @JsonKey(name: "currentDemand", defaultValue: "0")
  String? currentDemand;

  @JsonKey(name: "openingDpd")
  int? openingDpd;

  @JsonKey(name: "currentDpd")
  int? currentDpd;

  SmeAccountDetails({
    this.smeAccountId,
    this.allocatedUser,
    this.loanAccountNumber,
    this.clusterIdHostCif,
    this.borrowerConstitution,
    this.borrowerEntityName,
    this.lineOfBusiness,
    this.contractType,
    this.loanDate,
    this.loanAmount,
    this.numberOfInstallments,
    this.frequency,
    this.installmentAmount,
    this.nextInstallmentAmount,
    this.nextInstallmentDate,
    this.borrowerClusterId,
    this.aumAssetUnderManagement,
    this.contractStatus,
    this.peakAgeing,
    this.dueDay,
    this.npaCategory,
    this.totalOverdueAmount,
    this.dueDate,
    this.borrowerMobileNumber,
    this.overdueDemand,
    this.currentDemand,
    this.openingDpd,
    this.currentDpd,
  });

  factory SmeAccountDetails.fromJson(Map<String, dynamic> json) =>
      _$SmeAccountDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$SmeAccountDetailsToJson(this);
}

@JsonSerializable()
class SmeCustomerDetails {
  @JsonKey(name: "customerId")
  int? customerId;

  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  String? loanAccountNumber;

  @JsonKey(name: "customerName", defaultValue: "")
  String? customerName;

  @JsonKey(name: "borrowName", defaultValue: "")
  String? borrowName;

  @JsonKey(name: "borrowFathersName", defaultValue: "")
  String? borrowFathersName;

  @JsonKey(name: "borrowerAddress", defaultValue: "")
  String? borrowerAddress;

  @JsonKey(name: "borrowCustomerSegmentation", defaultValue: "")
  String? borrowCustomerSegmentation;

  @JsonKey(name: "borrowCustomerSubSegmentation", defaultValue: "")
  String? borrowCustomerSubSegmentation;

  @JsonKey(name: "borrowRegisteredAddress", defaultValue: "")
  String? borrowRegisteredAddress;

  @JsonKey(name: "borrowBusinessAddress", defaultValue: "")
  String? borrowBusinessAddress;

  @JsonKey(name: "borrowOfficeNumber", defaultValue: "")
  String? borrowOfficeNumber;

  @JsonKey(name: "borrowRepresentativeName", defaultValue: "")
  String? borrowRepresentativeName;

  @JsonKey(name: "borrowRepresentativeDesignation", defaultValue: "")
  String? borrowRepresentativeDesignation;

  @JsonKey(name: "borrowRepresentativeEmailId", defaultValue: "")
  String? borrowRepresentativeEmailId;

  @JsonKey(name: "coBorrowerMobileNumber", defaultValue: "")
  String? coBorrowerMobileNumber;

  @JsonKey(name: "coBorrowPermanentAddress", defaultValue: "")
  String? coBorrowPermanentAddress;

  @JsonKey(name: "coBorrowCurrentAddress", defaultValue: "")
  String? coBorrowCurrentAddress;

  @JsonKey(name: "guarantorCurrentAddress", defaultValue: "")
  String? guarantorCurrentAddress;

  @JsonKey(name: "guarantorPermanentAddress", defaultValue: "")
  String? guarantorPermanentAddress;

  @JsonKey(name: "borrowNonIndClusterId", defaultValue: "")
  String? borrowNonIndClusterId;

  @JsonKey(name: "coBorrowName", defaultValue: "")
  String? coBorrowName;

  @JsonKey(name: "guarantorBorrowName", defaultValue: "")
  String? guarantorBorrowName;

  @JsonKey(name: "guarantorMobileNumber", defaultValue: "")
  String? guarantorMobileNumber;

  SmeCustomerDetails(
      {this.customerId,
      this.loanAccountNumber,
      this.customerName,
      this.borrowName,
      this.borrowFathersName,
      this.borrowerAddress,
      this.borrowCustomerSegmentation,
      this.borrowCustomerSubSegmentation,
      this.borrowRegisteredAddress,
      this.borrowBusinessAddress,
      this.borrowOfficeNumber,
      this.borrowRepresentativeName,
      this.borrowRepresentativeDesignation,
      this.borrowRepresentativeEmailId,
      this.coBorrowerMobileNumber,
      this.coBorrowPermanentAddress,
      this.coBorrowCurrentAddress,
      this.guarantorCurrentAddress,
      this.guarantorPermanentAddress,
      this.borrowNonIndClusterId,
      this.coBorrowName,
      this.guarantorBorrowName,
      this.guarantorMobileNumber});

  factory SmeCustomerDetails.fromJson(Map<String, dynamic> json) =>
      _$SmeCustomerDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$SmeCustomerDetailsToJson(this);
}

@JsonSerializable()
class SmeLoanPerformance {
  @JsonKey(name: "performanceId")
  int? performanceId;

  @JsonKey(name: "amountCollectedTillDate", defaultValue: "0")
  String? amountCollectedTillDate;

  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  String? loanAccountNumber;

  @JsonKey(name: "noInstallmentPaid", defaultValue: "0")
  String? noInstallmentPaid;

  @JsonKey(name: "chequeReturnCharges", defaultValue: "0")
  String? chequeReturnCharges;

  @JsonKey(name: "aic", defaultValue: "0")
  String? aic;

  @JsonKey(name: "repossessionCharges", defaultValue: "0")
  String? repossessionCharges;

  @JsonKey(name: "disposalLossDate", defaultValue: "")
  String? disposalLossDate;

  @JsonKey(name: "delinquencyStringLast6", defaultValue: "")
  String? delinquencyStringLast6;

  @JsonKey(name: "pkId", defaultValue: "")
  String? pkId;

  @JsonKey(name: "acctId", defaultValue: "")
  String? acctId;

  SmeLoanPerformance(
      {this.performanceId,
      this.amountCollectedTillDate,
      this.loanAccountNumber,
      this.noInstallmentPaid,
      this.chequeReturnCharges,
      this.aic,
      this.repossessionCharges,
      this.disposalLossDate,
      this.delinquencyStringLast6,
      this.pkId,
      this.acctId});

  factory SmeLoanPerformance.fromJson(Map<String, dynamic> json) =>
      _$SmeLoanPerformanceFromJson(json);

  Map<String, dynamic> toJson() => _$SmeLoanPerformanceToJson(this);
}
