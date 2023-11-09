import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "account_details_response_model.g.dart";

@JsonSerializable()
class AccountDetailsResponseModel {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late AccountData accountData;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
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
  @JsonKey(name: "accountdetails")
  List<AccountDetailsData>? accountDetails;

  AccountData({this.accountDetails});

  factory AccountData.fromJson(Map<String, dynamic> json) =>
      _$AccountDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDataToJson(this);
}

@JsonSerializable()
class AccountDetailsData {
  @JsonKey(name: "loanAccountNumber")
  String? loanAccountNumber;

  @JsonKey(name: "primaryBorrower")
  PrimaryBorrower? primaryBorrower;

  @JsonKey(name: "coborrowers")
  List<CoBorrowers>? coBorrowers;

  @JsonKey(name: "loanDetails")
  LoanDetails? loanDetails;

  @JsonKey(name: "guarantors")
  List<Guarantors>? guarantors;

  @JsonKey(name: "linkedLoans")
  List<LinkedLoanDetails>? linkedLoanDetails;

  @JsonKey(name: "bureau")
  BureauHistory? bureauHistory;

  @JsonKey(name: "vehicleDetails")
  VehicleDetails? vehicleDetails;

  AccountDetailsData(
      {this.loanAccountNumber,
      this.primaryBorrower,
      this.coBorrowers,
      this.loanDetails,
      this.guarantors,
      this.linkedLoanDetails,
      this.bureauHistory,
      this.vehicleDetails});

  factory AccountDetailsData.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsDataToJson(this);
}

@JsonSerializable()
class PrimaryBorrower {
  @JsonKey(name: "photo")
  late String? photo;

  @JsonKey(name: "firstName")
  late String? firstName;

  @JsonKey(name: "lastName")
  late String? lastName;

  @JsonKey(name: "middleName")
  late String? middleName;

  @JsonKey(name: "clusterId")
  late String? clusterId;

  @JsonKey(name: "isIndividual")
  late bool isIndividual;

  @JsonKey(name: "representativeName")
  late String? representativeName;

  @JsonKey(name: "constitution")
  late String? constitution;

  @JsonKey(name: "entityName")
  late String? entityName;

  @JsonKey(name: "representativeDesignation")
  late String? representativeDesignation;

  @JsonKey(name: "representativeMobileNo")
  late String? representativeMobileNo;

  @JsonKey(name: "representativeEmail")
  late String? representativeEmail;

  @JsonKey(name: "fatherName")
  late String? fatherName;

  @JsonKey(name: "segment")
  late String? segment;

  @JsonKey(name: "segmentSubType")
  late String? segmentSubType;

  @JsonKey(name: "ucic")
  late String? uCic;

  @JsonKey(name: "contactAddress")
  late List<Address>? contactAddress;

  @JsonKey(name: "contactNumber")
  late List<ContactNumber>? contactNumber;

  PrimaryBorrower(
      {this.photo = "",
      this.firstName = "",
      this.lastName = "",
      this.middleName = "",
      this.clusterId = "",
      this.fatherName = "",
      this.segment = "",
      this.segmentSubType = "",
      this.isIndividual = false,
      this.constitution = "",
      this.representativeDesignation = "",
      this.representativeEmail = "",
      this.representativeMobileNo = "",
      this.representativeName = "",
      this.entityName = "",
      this.contactAddress,
      this.contactNumber,
      this.uCic = ""});
  factory PrimaryBorrower.fromJson(Map<String, dynamic> json) =>
      _$PrimaryBorrowerFromJson(json);

  Map<String, dynamic> toJson() => _$PrimaryBorrowerToJson(this);
}

@JsonSerializable()
class ContactNumber {
  @JsonKey(name: "phoneNumber")
  late String? phoneNumber;

  @JsonKey(name: "type")
  late String? type;

  ContactNumber({this.phoneNumber = "", this.type = ""});
  factory ContactNumber.fromJson(Map<String, dynamic> json) =>
      _$ContactNumberFromJson(json);

  Map<String, dynamic> toJson() => _$ContactNumberToJson(this);
}

@JsonSerializable()
class Address {
  @JsonKey(name: "addressLine1")
  late String? addressLine1;

  @JsonKey(name: "addressLine2")
  late String? addressLine2;

  @JsonKey(name: "city")
  late String? city;

  @JsonKey(name: "state")
  late String? state;

  @JsonKey(name: "type")
  late String? type;

  Address(
      {this.addressLine1 = "",
      this.addressLine2 = "",
      this.city = "",
      this.state = "",
      this.type = ""});

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  Map<String, dynamic> toJson() => _$AddressToJson(this);
}

@JsonSerializable()
class CoBorrowers {
  @JsonKey(name: "firstName")
  late String? firstName;
  @JsonKey(name: "lastName")
  late String? lastName;
  @JsonKey(name: "middleName")
  late String? middleName;
  @JsonKey(name: "contactAddress")
  late List<Address>? contactAddress;
  @JsonKey(name: "contactNumber")
  late List<ContactNumber>? contactNumber;

  CoBorrowers(
      {this.firstName = "",
      this.lastName = "",
      this.middleName = "",
      this.contactNumber,
      this.contactAddress});

  factory CoBorrowers.fromJson(Map<String, dynamic> json) =>
      _$CoBorrowersFromJson(json);

  Map<String, dynamic> toJson() => _$CoBorrowersToJson(this);
}

@JsonSerializable()
class LoanDetails {
  @JsonKey(name: "loanAccountNumber")
  late String? loanAccountNumber;

  @JsonKey(name: "lineOfBusiness")
  late String? lineOfBusiness;

  @JsonKey(name: "contractType")
  late String? contractType;

  @JsonKey(name: "loanDate")
  late String? loanDate;

  @JsonKey(name: "loanAmount")
  late double? loanAmount;

  @JsonKey(name: "noOfInstallments")
  late int? noOfInstallments;

  @JsonKey(name: "frequency")
  late String? frequency;

  @JsonKey(name: "nextInstallmentAmout")
  late double? nextInstallmentAmount;

  @JsonKey(name: "nextInstallmentDate")
  late String? nextInstallmentDate;

  @JsonKey(name: "futureSOH")
  late double? futureSOH;

  @JsonKey(name: "contractStatus")
  late String? contractStatus;

  @JsonKey(name: "openingDPD")
  late String? openingDPD;

  @JsonKey(name: "currentDPD")
  late String? currentDPD;

  @JsonKey(name: "peakAgeing")
  late String? peakAgeing;

  @JsonKey(name: "amountCollectedTillDate")
  late double? amountCollectedTillDate;

  @JsonKey(name: "noOfInstallmentsPaid")
  late int? noOfInstallmentsPaid;

  @JsonKey(name: "totalOverdue")
  late double? totalOverdue;

  @JsonKey(name: "chequeReturnCharges")
  late double? chequeReturnCharges;

  @JsonKey(name: "afc")
  late String? aic;

  @JsonKey(name: "legalCharges")
  late double? legalCharges;

  @JsonKey(name: "vehicleReleaseCharges")
  late double? vehicleReleaseCharges;

  @JsonKey(name: "cashHandlingCharges")
  late double? cashHandlingCharges;

  @JsonKey(name: "npaCategory")
  late dynamic npaCategory;

  @JsonKey(name: "disposalLossDate")
  late String? disposalLossDate;

  @JsonKey(name: "deliquencyString")
  late String? deliquencyString;

  @JsonKey(name: "collectionPropensity")
  late String? collectionPropensity;

  @JsonKey(name: "dueDay")
  late String? dueDay;

  @JsonKey(name: "dueDate")
  late String? dueDate;

  @JsonKey(name: "instalmentType")
  late String? instalmentType;

  @JsonKey(name: "amountFinanced")
  late String? amountFinanced;

  @JsonKey(name: "loanTenure")
  late int? loanTenure;

  @JsonKey(name: "loanRate")
  late double? loanRate;

  @JsonKey(name: "repaymentSchedule")
  late List<RepaymentSchedule>? repaymentSchedule;

  LoanDetails({
    this.loanAccountNumber = "",
    this.aic = "",
    this.amountCollectedTillDate = 0.0,
    this.amountFinanced = "",
    this.cashHandlingCharges = 0.0,
    this.chequeReturnCharges = 0.0,
    this.collectionPropensity = "",
    this.contractStatus = "",
    this.contractType = "",
    this.currentDPD = "",
    this.deliquencyString = "",
    this.disposalLossDate = "",
    this.dueDate = "",
    this.dueDay = "",
    this.frequency = "",
    this.futureSOH = 0.0,
    this.instalmentType = "",
    this.legalCharges = 0.0,
    this.lineOfBusiness = "",
    this.loanAmount = 0.0,
    this.loanDate = "",
    this.loanRate = 0.0,
    this.loanTenure = 0,
    this.nextInstallmentAmount = 0.0,
    this.nextInstallmentDate = "",
    this.noOfInstallments = 0,
    this.noOfInstallmentsPaid = 0,
    this.npaCategory,
    this.openingDPD = "",
    this.peakAgeing = "",
    this.repaymentSchedule,
    this.totalOverdue = 0.0,
    this.vehicleReleaseCharges = 0.0,
  });
  factory LoanDetails.fromJson(Map<String, dynamic> json) =>
      _$LoanDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$LoanDetailsToJson(this);
}

@JsonSerializable()
class RepaymentSchedule {
  @JsonKey(name: "installmentNo")
  late int? installmentNo;

  @JsonKey(name: "installmentDate")
  late String? installmentDate;

  @JsonKey(name: "installmentAmout")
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
class Guarantors {
  @JsonKey(name: "firstName")
  late String? firstName;

  @JsonKey(name: "permanentAddress")
  late Address? permanentAddress;

  @JsonKey(name: "contactAddress")
  late List<Address>? contactAddress;

  @JsonKey(name: "contactNumber")
  late List<ContactNumber>? contactNumber;

  Guarantors(
      {this.firstName = "",
      this.permanentAddress,
      this.contactAddress,
      this.contactNumber});

  factory Guarantors.fromJson(Map<String, dynamic> json) =>
      _$GuarantorsFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorsToJson(this);
}

@JsonSerializable()
class LinkedLoanDetails {
  @JsonKey(name: "businessLine")
  late String? businessLine;

  @JsonKey(name: "noOfAccounts")
  late int? noOfAccounts;

  @JsonKey(name: "npc/bd/dl")
  late int? npcBdDlCaseCount;

  @JsonKey(name: "amountOverdue")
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
  @JsonKey(name: "offusLastPaymentDate")
  late String? offUsLastPaymentDate;

  @JsonKey(name: "offusLastPaymentAmount")
  late double? offUsLastPaymentAmount;

  @JsonKey(name: "offusDefaultDate")
  late String? offUsDefaultDate;

  @JsonKey(name: "offusDefaultDPD")
  late String? offUsDefaultDPD;

  @JsonKey(name: "productType")
  late String? productType;

  @JsonKey(name: "writtenoff")
  late String? writtenOff;

  @JsonKey(name: "SuitfiledandWilfulDefaulter")
  late String? suitFiledAndWilfulDefaulter;

  @JsonKey(name: "bureauAddress")
  late List<Address>? bureauAddress;

  @JsonKey(name: "bureauContactDetails")
  late List<ContactNumber>? bureauContactDetails;

  BureauHistory(
      {this.offUsLastPaymentDate = "",
      this.offUsLastPaymentAmount = 0.0,
      this.offUsDefaultDate = "",
      this.offUsDefaultDPD = "",
      this.productType = "",
      this.writtenOff = "",
      this.suitFiledAndWilfulDefaulter = "",
      this.bureauAddress,
      this.bureauContactDetails});

  factory BureauHistory.fromJson(Map<String, dynamic> json) =>
      _$BureauHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$BureauHistoryToJson(this);
}

@JsonSerializable()
class VehicleDetails {
  @JsonKey(name: "serialNumber")
  late String? serialNumber;

  @JsonKey(name: "rcUpdated")
  late bool? rcUpdated;

  @JsonKey(name: "vehicleColour")
  late String? vehicleColour;

  @JsonKey(name: "vehicleManufacturingYear")
  late String? vehicleManufacturingYear;

  VehicleDetails(
      {this.serialNumber = "",
      this.rcUpdated = false,
      this.vehicleColour = "",
      this.vehicleManufacturingYear = ""});

  factory VehicleDetails.fromJson(Map<String, dynamic> json) =>
      _$VehicleDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDetailsToJson(this);
}
