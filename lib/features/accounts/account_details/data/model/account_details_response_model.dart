import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "account_details_response_model.g.dart";

@JsonSerializable()
class AccountDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late AccountData? accountData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AccountDetailsResponseModel({
    required this.status,
    required this.accountData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AccountDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsResponseModelToJson(this);
}

@JsonSerializable()
class AccountData {
  @JsonKey(name: "accountdetails", defaultValue: [])
  List<AccountDetailsData>? accountDetails;

  AccountData({this.accountDetails});

  factory AccountData.fromJson(Map<String, dynamic> json) =>
      _$AccountDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDataToJson(this);
}

@JsonSerializable()
class AccountDetailsData {
  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  String? loanAccountNumber;

  @JsonKey(name: "accountType", defaultValue: "")
  String? accountType;

  @JsonKey(name: "primaryBorrower")
  PrimaryBorrower? primaryBorrower;

  @JsonKey(name: "coborrowers", defaultValue: [])
  List<CoBorrowers>? coBorrowers;

  @JsonKey(name: "loanDetails")
  LoanDetails? loanDetails;

  @JsonKey(name: "guarantors", defaultValue: [])
  List<Guarantors>? guarantors;

  @JsonKey(name: "linkedLoans", defaultValue: [])
  List<LinkedLoanDetails>? linkedLoanDetails;

  @JsonKey(name: "bureau")
  BureauHistory? bureauHistory;

  @JsonKey(name: "vehicleDetails")
  VehicleDetails? vehicleDetails;

  @JsonKey(name: "locationHistory")
  LocationHistory? locationHistory;

  @JsonKey(name: "branchCode", defaultValue: "")
  late String? loanAccountBranchCode;

  @JsonKey(name: "fiLocationHistory", defaultValue: [])
  List<FILocationHistory>? fILocationHistory;

  @JsonKey(name: "allocatedUser", defaultValue: "")
  String? allocatedUser;

  @JsonKey(name: "allocatedToCurrentUser", defaultValue: false)
  bool? allocatedToCurrentUser;

  @JsonKey(name: "isPresettlementApproved", defaultValue: false)
  final bool? isPresettlementApproved;

  @JsonKey(name: "showLinkedLoanUpdates", defaultValue: false)
  final bool? showLinkedLoanUpdate;

  @JsonKey(name: "isSettlementApproved", defaultValue: false)
  final bool? isSettlementApproved;

  @JsonKey(name: "settlementvalidtill", defaultValue: "")
  String? settlementValidTill;

  @JsonKey(name: "loanBankAccount")
  LoanBankAccount? loanBankAccount;

  @JsonKey(name: "isRepaymentAboveTwoLakh")
  final bool? isRepaymentAboveTwoLakh;

  @JsonKey(name: "srVisitReqStat", defaultValue: "")
  final String? srVisitReqStat;

  @JsonKey(name: "srVisitStatusDspDate", defaultValue: "")
  final String? srVisitStatusDspDate;

  @JsonKey(name: "srVisitStatusExpDate", defaultValue: "")
  final String? srVisitStatusExpDate;

  AccountDetailsData(
      {this.loanAccountNumber,
      this.accountType,
      this.primaryBorrower,
      this.coBorrowers,
      this.loanDetails,
      this.guarantors,
      this.linkedLoanDetails,
      this.bureauHistory,
      this.locationHistory,
      this.loanAccountBranchCode,
      this.allocatedUser,
      this.vehicleDetails,
      this.allocatedToCurrentUser,
      this.showLinkedLoanUpdate,
      this.isPresettlementApproved,
      this.isSettlementApproved,
      this.settlementValidTill,
      this.loanBankAccount,
      this.isRepaymentAboveTwoLakh,
      this.srVisitReqStat,
      this.srVisitStatusDspDate,
      this.fILocationHistory,
      this.srVisitStatusExpDate});

  factory AccountDetailsData.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsDataToJson(this);
}

@JsonSerializable()
class PrimaryBorrower {
  @JsonKey(name: "photo", defaultValue: "")
  late String? photo;

  @JsonKey(name: "firstName", defaultValue: "")
  late String? firstName;

  @JsonKey(name: "lastName", defaultValue: "")
  late String? lastName;

  @JsonKey(name: "middleName", defaultValue: "")
  late String? middleName;

  @JsonKey(name: "clusterId", defaultValue: "")
  late String? clusterId;

  @JsonKey(name: "isIndividual", defaultValue: false)
  late bool? isIndividual;

  @JsonKey(name: "representativeName", defaultValue: "")
  late String? representativeName;

  @JsonKey(name: "constitution", defaultValue: "")
  late String? constitution;

  @JsonKey(name: "entityName", defaultValue: "")
  late String? entityName;

  @JsonKey(name: "representativeDesignation", defaultValue: "")
  late String? representativeDesignation;

  @JsonKey(name: "representativeEmail", defaultValue: "")
  late String? representativeEmail;

  @JsonKey(name: "fatherName", defaultValue: "")
  late String? fatherName;

  @JsonKey(name: "segmentName", defaultValue: "")
  late String? segment;

  @JsonKey(name: "subTypeSegmentName", defaultValue: "")
  late String? segmentSubType;

  @JsonKey(name: "ucic", defaultValue: "")
  late String? uCic;

  @JsonKey(name: "contactAddress", defaultValue: [])
  late List<Address>? contactAddress;

  @JsonKey(name: "contactNumber", defaultValue: [])
  late List<ContactNumber>? contactNumber;

  PrimaryBorrower(
      {this.photo,
      this.firstName,
      this.lastName,
      this.middleName,
      this.clusterId,
      this.fatherName,
      this.segment,
      this.segmentSubType,
      this.isIndividual,
      this.constitution,
      this.representativeDesignation,
      this.representativeEmail,
      this.representativeName,
      this.entityName,
      this.contactAddress,
      this.contactNumber,
      this.uCic});
  factory PrimaryBorrower.fromJson(Map<String, dynamic> json) =>
      _$PrimaryBorrowerFromJson(json);

  Map<String, dynamic> toJson() => _$PrimaryBorrowerToJson(this);
}

@JsonSerializable()
class ContactNumber {
  @JsonKey(name: "primaryBorrowerContactNumberId", defaultValue: 0)
  final int? primaryBorrowerContactNumberId;

  @JsonKey(name: "phoneNumber", defaultValue: "")
  late String? phoneNumber;

  @JsonKey(name: "type", defaultValue: "")
  late String? type;

  @JsonKey(name: "invalidContactNumber", defaultValue: false)
  late bool? isContactNumberValid;

  @JsonKey(name: "isMobileNo", defaultValue: false)
  late bool? isMobileNo;

  @JsonKey(name: "isUnverified", defaultValue: false)
  late bool? isUnverified;

  ContactNumber({
    this.primaryBorrowerContactNumberId,
    this.phoneNumber,
    this.type,
    this.isMobileNo,
    this.isContactNumberValid,
    this.isUnverified,
  });
  factory ContactNumber.fromJson(Map<String, dynamic> json) =>
      _$ContactNumberFromJson(json);

  Map<String, dynamic> toJson() => _$ContactNumberToJson(this);
}

@JsonSerializable()
class Address {
  @JsonKey(name: "addressLine1", defaultValue: "")
  late String? addressLine1;

  @JsonKey(name: "addressLine2", defaultValue: "")
  late String? addressLine2;

  @JsonKey(name: "addressLine3", defaultValue: "")
  late String? addressLine3;

  @JsonKey(name: "city", defaultValue: "")
  late String? city;

  @JsonKey(name: "state", defaultValue: "")
  late String? state;

  @JsonKey(name: "type", defaultValue: "")
  late String? type;

  @JsonKey(name: "addressValid", defaultValue: false)
  late bool? isAddressValid;

  @JsonKey(name: "zipCode", defaultValue: "")
  final String? zipCode;

  Address(
      {this.addressLine1,
      this.addressLine2,
      this.addressLine3,
      this.city,
      this.state,
      this.type,
      this.isAddressValid,
      this.zipCode});

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  Map<String, dynamic> toJson() => _$AddressToJson(this);
}

@JsonSerializable()
class CoBorrowers {
  @JsonKey(name: "firstName", defaultValue: "")
  late String? firstName;
  @JsonKey(name: "lastName", defaultValue: "")
  late String? lastName;
  @JsonKey(name: "middleName", defaultValue: "")
  late String? middleName;
  @JsonKey(name: "contactAddress", defaultValue: [])
  late List<Address>? contactAddress;
  @JsonKey(name: "contactNumber", defaultValue: [])
  late List<ContactNumber>? contactNumber;
  @JsonKey(name: "mobileNumber", defaultValue: "")
  late String? mobileNumber;

  CoBorrowers(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.mobileNumber,
      this.contactNumber,
      this.contactAddress});

  factory CoBorrowers.fromJson(Map<String, dynamic> json) =>
      _$CoBorrowersFromJson(json);

  Map<String, dynamic> toJson() => _$CoBorrowersToJson(this);
}

@JsonSerializable()
class LoanDetails {
  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  late String? loanAccountNumber;

  @JsonKey(name: "lineOfBusiness", defaultValue: "")
  late String? lineOfBusiness;

  @JsonKey(name: "contractType", defaultValue: "")
  late String? contractType;

  @JsonKey(name: "loanDate", defaultValue: "")
  late String? loanDate;

  @JsonKey(name: "loanAmount", defaultValue: 0.00)
  late double? loanAmount;

  @JsonKey(name: "noOfInstallments", defaultValue: 0)
  late int? noOfInstallments;

  @JsonKey(name: "frequency", defaultValue: "")
  late String? frequency;

  @JsonKey(name: "installmentAmout", defaultValue: 0.0)
  late double? installmentAmount;

  @JsonKey(name: "nextInstallmentAmout", defaultValue: 0.00)
  late double? nextInstallmentAmount;

  @JsonKey(name: "nextInstallmentDate", defaultValue: "")
  late String? nextInstallmentDate;

  @JsonKey(name: "futureSOH", defaultValue: 0.00)
  late double? futureSOH;

  @JsonKey(name: "aum", defaultValue: 0.00)
  late double? aum;

  @JsonKey(name: "contractStatus", defaultValue: "")
  late String? contractStatus;

  @JsonKey(name: "openingDPD", defaultValue: "")
  late String? openingDPD;

  @JsonKey(name: "currentDPD", defaultValue: "")
  late String? currentDPD;

  @JsonKey(name: "peakAgeing", defaultValue: 0)
  late int? peakAgeing;

  @JsonKey(name: "amountCollectedTillDate", defaultValue: 0.00)
  late double? amountCollectedTillDate;

  @JsonKey(name: "noOfInstallmentPaid", defaultValue: 0)
  late int? noOfInstallmentsPaid;

  @JsonKey(name: "totalOverdue", defaultValue: 0.00)
  late double? totalOverdue;

  @JsonKey(name: "currentDemand", defaultValue: 0.00)
  late double? currentDemand;

  @JsonKey(name: "overdueDemand", defaultValue: 0.00)
  late double? overdueDemand;

  @JsonKey(name: "openingAgeing", defaultValue: 0)
  late int? openingAgeing;

  @JsonKey(name: "currentAgeing", defaultValue: 0)
  late int? currentAgeing;

  @JsonKey(name: "chequeReturnCharges", defaultValue: 0.00)
  late double? chequeReturnCharges;

  @JsonKey(name: "aic", defaultValue: 0.0)
  late double? aic;

  @JsonKey(name: "legalCharges", defaultValue: 0.00)
  late double? legalCharges;

  @JsonKey(name: "vehicleReleaseCharges", defaultValue: 0.00)
  late double? vehicleReleaseCharges;

  @JsonKey(name: "npaCategory", defaultValue: "")
  late String? npaCategory;

  @JsonKey(name: "disposalLossDate", defaultValue: "")
  late String? disposalLossDate;

  @JsonKey(name: "deliquencyString", defaultValue: "")
  late String? deliquencyString;

  @JsonKey(name: "collectionPropensity", defaultValue: "")
  late String? collectionPropensity;

  @JsonKey(name: "dueDay", defaultValue: "")
  late String? dueDay;

  @JsonKey(name: "dueDate", defaultValue: "")
  late String? dueDate;

  @JsonKey(name: "instalmentType", defaultValue: "")
  late String? instalmentType;

  @JsonKey(name: "amountFinanced", defaultValue: 0.0)
  late double? amountFinanced;

  @JsonKey(name: "loanTenure", defaultValue: 0)
  late int? loanTenure;

  @JsonKey(name: "loanRate", defaultValue: "")
  late String? loanRate;

  @JsonKey(name: "repoStatus", defaultValue: "")
  late String? repoStatus;

  @JsonKey(name: "legalInitiated", defaultValue: false)
  final bool? legalInitiated;

  @JsonKey(name: "nachStatus", defaultValue: "")
  String? nachStatus;

  @JsonKey(name: "legalInitiatedDate", defaultValue: "")
  String? legalInitiatedDate;

  @JsonKey(name: "repossessionDate", defaultValue: "")
  String? repossessionDate;

  LoanDetails(
      {this.loanAccountNumber,
      this.aic,
      this.amountCollectedTillDate,
      this.amountFinanced,
      this.chequeReturnCharges,
      this.collectionPropensity,
      this.contractStatus,
      this.contractType,
      this.currentDPD,
      this.installmentAmount,
      this.deliquencyString,
      this.disposalLossDate,
      this.dueDate,
      this.dueDay,
      this.frequency,
      this.futureSOH,
      this.aum,
      this.instalmentType,
      this.legalCharges,
      this.lineOfBusiness,
      this.loanAmount,
      this.loanDate,
      this.loanRate,
      this.loanTenure,
      this.nextInstallmentAmount,
      this.nextInstallmentDate,
      this.noOfInstallments,
      this.noOfInstallmentsPaid,
      this.npaCategory,
      this.openingDPD,
      this.peakAgeing,
      this.totalOverdue,
      this.currentDemand,
      this.overdueDemand,
      this.currentAgeing,
      this.openingAgeing,
      this.vehicleReleaseCharges,
      this.repoStatus,
      this.legalInitiated,
      this.legalInitiatedDate,
      this.repossessionDate});
  factory LoanDetails.fromJson(Map<String, dynamic> json) =>
      _$LoanDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$LoanDetailsToJson(this);
}

@JsonSerializable()
class RepaymentSchedule {
  @JsonKey(name: "installmentNo", defaultValue: 0)
  late int? installmentNo;

  @JsonKey(name: "installmentDate", defaultValue: "")
  late String? installmentDate;

  @JsonKey(name: "installmentAmount", defaultValue: 0.00)
  late double? installmentAmount;

  RepaymentSchedule(
      {this.installmentNo = 0,
      this.installmentDate = "",
      this.installmentAmount = 0.0});
  factory RepaymentSchedule.fromJson(Map<String, dynamic> json) =>
      _$RepaymentScheduleFromJson(json);

  Map<String, dynamic> toJson() => _$RepaymentScheduleToJson(this);
}

@JsonSerializable()
class FILocationHistory {
  @JsonKey(name: "latitude", defaultValue: 0.0)
  late double? latitude;

  @JsonKey(name: "longitude", defaultValue: 0.0)
  late double? longitude;

  FILocationHistory({this.latitude, this.longitude});
  factory FILocationHistory.fromJson(Map<String, dynamic> json) =>
      _$FILocationHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$FILocationHistoryToJson(this);
}

@JsonSerializable()
class Guarantors {
  @JsonKey(name: "firstName", defaultValue: "")
  late String? firstName;

  @JsonKey(name: "lastName", defaultValue: "")
  late String? lastName;

  @JsonKey(name: "middleName", defaultValue: "")
  late String? middleName;

  @JsonKey(name: "contactAddress", defaultValue: [])
  late List<Address>? contactAddress;

  @JsonKey(name: "contactNumber", defaultValue: [])
  late List<ContactNumber>? contactNumber;

  @JsonKey(name: "mobileNumber", defaultValue: "")
  late String? mobileNumber;

  Guarantors(
      {this.firstName,
      this.middleName,
      this.lastName,
      this.mobileNumber,
      this.contactAddress,
      this.contactNumber});

  factory Guarantors.fromJson(Map<String, dynamic> json) =>
      _$GuarantorsFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorsToJson(this);
}

@JsonSerializable()
class LinkedLoanDetails {
  @JsonKey(name: "businessLine", defaultValue: "")
  late String? businessLine;

  @JsonKey(name: "noOfAccounts", defaultValue: 0)
  late int? noOfAccounts;

  @JsonKey(name: "npcBdDl", defaultValue: 0)
  late int? npcBdDlCaseCount;

  @JsonKey(name: "amountOverdue", defaultValue: 0.00)
  late double? amountOverdue;

  LinkedLoanDetails(
      {this.businessLine = "",
      this.noOfAccounts = 0,
      this.npcBdDlCaseCount = 0,
      this.amountOverdue = 0.0});

  factory LinkedLoanDetails.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanDetailsToJson(this);
}

@JsonSerializable()
class BureauHistory {
  @JsonKey(name: "bureauAsOnDate", defaultValue: "")
  late String? bureauAsOnDate;

  @JsonKey(name: "offusLastPaymentDate", defaultValue: "")
  late String? offUsLastPaymentDate;

  @JsonKey(name: "offusLastPaymentAmount", defaultValue: 0.00)
  late double? offUsLastPaymentAmount;

  @JsonKey(name: "offusDefaultDate", defaultValue: "")
  late String? offUsDefaultDate;

  @JsonKey(name: "offusDefaultDPD", defaultValue: 0)
  late int? offUsDefaultDPD;

  @JsonKey(name: "productType", defaultValue: "")
  late String? productType;

  @JsonKey(name: "writtenoff", defaultValue: false)
  late bool? writtenOff;

  @JsonKey(name: "SuitfiledandWilfulDefaulter", defaultValue: false)
  late bool? suitFiledAndWilfulDefaulter;

  @JsonKey(name: "bureauAddress", defaultValue: [])
  late List<Address>? bureauAddress;

  @JsonKey(name: "bureauContactDetails", defaultValue: [])
  late List<ContactNumber>? bureauContactDetails;

  BureauHistory(
      {this.offUsLastPaymentDate,
      this.bureauAsOnDate,
      this.offUsLastPaymentAmount,
      this.offUsDefaultDate,
      this.offUsDefaultDPD,
      this.productType,
      this.writtenOff,
      this.suitFiledAndWilfulDefaulter,
      this.bureauAddress,
      this.bureauContactDetails});

  factory BureauHistory.fromJson(Map<String, dynamic> json) =>
      _$BureauHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$BureauHistoryToJson(this);
}

@JsonSerializable()
class VehicleDetails {
  @JsonKey(name: "serialNumber", defaultValue: "")
  late String? serialNumber;

  @JsonKey(name: "vehicleMakeAndModel", defaultValue: "")
  late String? makeAndModel;

  @JsonKey(name: "rcUpdated", defaultValue: false)
  late bool? rcUpdated;

  @JsonKey(name: "vehicleColour", defaultValue: "")
  late String? vehicleColour;

  @JsonKey(name: "vehicleManufacturingYear", defaultValue: 0)
  late int? vehicleManufacturingYear;

  VehicleDetails(
      {this.serialNumber,
      this.makeAndModel,
      this.rcUpdated,
      this.vehicleColour,
      this.vehicleManufacturingYear});

  factory VehicleDetails.fromJson(Map<String, dynamic> json) =>
      _$VehicleDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDetailsToJson(this);
}

@JsonSerializable()
class LocationHistory {
  @JsonKey(name: "lastVisitedAddress")
  late LocationHistoryDetails? lastVisitedAddress;

  @JsonKey(name: "lastReceiptGenerationAddress")
  late LocationHistoryDetails? lastReceiptGenerationAddress;

  LocationHistory({this.lastVisitedAddress, this.lastReceiptGenerationAddress});

  factory LocationHistory.fromJson(Map<String, dynamic> json) =>
      _$LocationHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$LocationHistoryToJson(this);
}

@JsonSerializable()
class LocationHistoryDetails {
  @JsonKey(name: "contactAddress", defaultValue: "")
  late String? contactAddress;

  @JsonKey(name: "latitude", defaultValue: 0.0)
  late double? latitude;

  @JsonKey(name: "longitude", defaultValue: 0.0)
  late double? longitude;

  LocationHistoryDetails({this.contactAddress, this.latitude, this.longitude});

  factory LocationHistoryDetails.fromJson(Map<String, dynamic> json) =>
      _$LocationHistoryDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$LocationHistoryDetailsToJson(this);
}

@JsonSerializable()
class LoanBankAccount {
  @JsonKey(name: "loanbankaccountdetailsid", defaultValue: 0)
  late int? loanBankAccountDetailsId;

  @JsonKey(name: "loanaccountnumber", defaultValue: "")
  late String? loanAccountNumber;

  @JsonKey(name: "accountholdername", defaultValue: "")
  late String? accountHolderName;

  @JsonKey(name: "bankaccountnumber", defaultValue: "")
  late String? bankAccountNumber;

  @JsonKey(name: "bankaccounttype", defaultValue: "")
  late String? bankAccountType;

  @JsonKey(name: "bankaccountname", defaultValue: "")
  late String? bankAccountName;

  @JsonKey(name: "customertype", defaultValue: "")
  late String? customerType;

  @JsonKey(name: "ifsccode", defaultValue: "")
  late String? ifscCode;

  @JsonKey(name: "bankaccountstatus", defaultValue: "")
  late String? bankAccountStatus;

  @JsonKey(name: "nachstatus", defaultValue: "")
  late String? nachStatus;

  @JsonKey(name: "nachinitiateddate", defaultValue: "")
  late String? nachInitiatedDate;

  LoanBankAccount({
    this.loanBankAccountDetailsId,
    this.loanAccountNumber,
    this.accountHolderName,
    this.bankAccountNumber,
    this.bankAccountType,
    this.bankAccountName,
    this.customerType,
    this.ifscCode,
    this.bankAccountStatus,
    this.nachStatus,
    this.nachInitiatedDate,
  });
  factory LoanBankAccount.fromJson(Map<String, dynamic> json) =>
      _$LoanBankAccountFromJson(json);

  Map<String, dynamic> toJson() => _$LoanBankAccountToJson(this);
}
