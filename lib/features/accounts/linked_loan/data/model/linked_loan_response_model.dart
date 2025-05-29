import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "linked_loan_response_model.g.dart";

@JsonSerializable()
class LinkedLoanResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late LinkedLoanDataModel? data;

  LinkedLoanResponseModel({
    required this.status,
    this.errorCode = "",
    this.errorResponse,
  });

  factory LinkedLoanResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanResponseModelToJson(this);
}

@JsonSerializable()
class LinkedLoanDataModel {
  @JsonKey(name: "customerName", defaultValue: "")
  late String? customerName;

  @JsonKey(name: "totalNoOfAccounts", defaultValue: 0)
  late int? totalNoOfAccounts;

  @JsonKey(name: "totalCount", defaultValue: 0)
  late int? totalCount;

  @JsonKey(name: "linkedLoanDetails", defaultValue: [])
  late List<LinkedLoanItemModel> linkedLoans;

  @JsonKey(name: "primaryBorrowerContactNumberList", defaultValue: [])
  late List<PrimaryBorrowerContactNumberList>? contactNumberList;

  @JsonKey(name: "contactAddress", defaultValue: [])
  late List<ContactAddressModel>? contactAddressList;

  LinkedLoanDataModel({
    this.customerName,
    this.totalNoOfAccounts,
    this.totalCount,
    required this.linkedLoans,
    this.contactNumberList,
    this.contactAddressList,
  });

  factory LinkedLoanDataModel.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanDataModelToJson(this);
}

@JsonSerializable()
class LinkedLoanItemModel {
  @JsonKey(name: "contractStatus", defaultValue: "")
  late String? contractStatus;

  @JsonKey(name: "updatesCount", defaultValue: 0)
  late int? updatesCount;

  @JsonKey(name: "lineOfBusiness", defaultValue: "")
  late String? lineOfBusiness;

  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  @JsonKey(name: "executiveName", defaultValue: "")
  late String? executiveName;

  @JsonKey(name: "allocationUser", defaultValue: "")
  late String? allocationUser;

  @JsonKey(name: "executiveContactNumber", defaultValue: "")
  late String? executiveContactNumber;

  @JsonKey(name: "dispositionAlerts")
  late DispositionAlertModel? dispositionAlert;

  @JsonKey(name: "nonDispositionAlerts")
  late NonDispositionAlertModel? nonDispositionAlert;

  @JsonKey(name: "isAllocatedUser", defaultValue: false)
  final bool? allocatedUser;

  @JsonKey(name: "isAllocatedToMyReportee", defaultValue: false)
  final bool? isAllocatedToMyReportee;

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

  @JsonKey(name: "openingDPD", defaultValue: "")
  final String? openingDPD;

  @JsonKey(name: "currentDPD", defaultValue: "")
  final String? currentDPD;

  @JsonKey(name: "currentDemand", defaultValue: 0.0)
  final double? currentDemand;

  @JsonKey(name: "openingAgeing", defaultValue: 0)
  late int? openingAgeing;

  @JsonKey(name: "currentAgeing", defaultValue: 0)
  late int? currentAgeing;

  @JsonKey(name: "entityName", defaultValue: "")
  final String? entityName;

  @JsonKey(name: "disposalLossAmount", defaultValue: 0.0)
  final double? disposalLossAmount;

  @JsonKey(name: "disposalLossDate", defaultValue: "")
  final String? disposalLossDate;

  @JsonKey(name: "badDebtDate", defaultValue: "")
  final String? badDebtDate;

  @JsonKey(name: "dueDate", defaultValue: "")
  final String? dueDate;

  @JsonKey(name: "aic", defaultValue: 0.0)
  final double? aic;

  LinkedLoanItemModel(
      {this.contractStatus,
      this.updatesCount,
      this.lineOfBusiness,
      this.hpaNo,
      this.executiveName,
      this.allocationUser,
      this.executiveContactNumber,
      this.dispositionAlert,
      this.nonDispositionAlert,
      this.allocatedUser,
      this.isAllocatedToMyReportee,
      this.firstName,
      this.middleName,
      this.fatherName,
      this.lastName,
      this.overdueDemand,
      this.currentDemand,
      this.currentAgeing,
      this.openingAgeing,
      this.currentDPD,
      this.openingDPD,
      this.badDebtDate,
      this.disposalLossAmount,
      this.disposalLossDate,
      this.entityName,
      this.dueDate,
      this.aic});

  factory LinkedLoanItemModel.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanItemModelToJson(this);
}

@JsonSerializable()
class DispositionAlertModel {
  @JsonKey(name: "disposition", defaultValue: "")
  late String? disposition;

  @JsonKey(name: "subDisposition", defaultValue: "")
  late String? subDisposition;

  @JsonKey(name: "actionCode", defaultValue: "")
  late String? actionCode;

  @JsonKey(name: "dispositionAlertDate", defaultValue: "")
  late String? dispositionAlertDate;

  DispositionAlertModel({
    this.disposition,
    this.subDisposition,
    this.actionCode,
    this.dispositionAlertDate,
  });

  factory DispositionAlertModel.fromJson(Map<String, dynamic> json) =>
      _$DispositionAlertModelFromJson(json);

  Map<String, dynamic> toJson() => _$DispositionAlertModelToJson(this);
}

@JsonSerializable()
class NonDispositionAlertModel {
  @JsonKey(name: "legalInitiated", defaultValue: false)
  late bool? legalInitiated;

  @JsonKey(name: "legalInitiatedDate", defaultValue: "")
  late String? legalInitiatedDate;

  @JsonKey(name: "paymentAmount", defaultValue: 0.0)
  late double? paymentAmount;

  @JsonKey(name: "paymentDate", defaultValue: "")
  late String? paymentDate;

  @JsonKey(name: "repossessionDate", defaultValue: "")
  late String? repossessionDate;

  @JsonKey(name: "repossessionStatus", defaultValue: "")
  late String? repossessionStatus;

  NonDispositionAlertModel({
    this.legalInitiated,
    this.legalInitiatedDate,
    this.paymentAmount,
    this.paymentDate,
    this.repossessionDate,
    this.repossessionStatus,
  });

  factory NonDispositionAlertModel.fromJson(Map<String, dynamic> json) =>
      _$NonDispositionAlertModelFromJson(json);

  Map<String, dynamic> toJson() => _$NonDispositionAlertModelToJson(this);
}

@JsonSerializable()
class PrimaryBorrowerContactNumberList {
  @JsonKey(name: "primaryBorrowerContactNumberId", defaultValue: 0)
  int? primaryBorrowerContactNumberId;
  @JsonKey(name: "primaryBorrowerContactNumberType", defaultValue: "")
  String? primaryBorrowerContactNumberType;
  @JsonKey(name: "contactNumber", defaultValue: "")
  String? contactNumber;
  @JsonKey(name: "isMobileNo", defaultValue: false)
  bool? isMobileNo;
  @JsonKey(name: "isMainContact", defaultValue: false)
  bool? isMainContact;
  @JsonKey(name: "invalidContactNumber", defaultValue: false)
  bool? isInvalidContactNumber;

  PrimaryBorrowerContactNumberList(
      {this.primaryBorrowerContactNumberId,
      this.primaryBorrowerContactNumberType,
      this.contactNumber,
      this.isMobileNo,
      this.isMainContact,
      this.isInvalidContactNumber});

  factory PrimaryBorrowerContactNumberList.fromJson(
          Map<String, dynamic> json) =>
      _$PrimaryBorrowerContactNumberListFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PrimaryBorrowerContactNumberListToJson(this);
}

@JsonSerializable()
class ContactAddressModel {
  @JsonKey(name: "primaryBorrowerAddressId", defaultValue: 0)
  int? primaryBorrowerAddressId;
  @JsonKey(name: "primaryBorrowerAddressType", defaultValue: "")
  String? primaryBorrowerAddressType;
  @JsonKey(name: "addressLine1", defaultValue: "")
  String? addressLine1;
  @JsonKey(name: "addressLine2", defaultValue: "")
  String? addressLine2;
  @JsonKey(name: "addressLine3", defaultValue: "")
  String? addressLine3;
  @JsonKey(name: "city", defaultValue: "")
  String? city;
  @JsonKey(name: "state", defaultValue: "")
  String? state;
  @JsonKey(name: "createdDt", defaultValue: "")
  String? createdDt;
  @JsonKey(name: "updatedDt", defaultValue: "")
  String? updatedDt;
  @JsonKey(name: "mainContact", defaultValue: false)
  bool? mainContact;
  @JsonKey(name: "invalidAddress", defaultValue: false)
  bool? invalidAddress;

  ContactAddressModel({
    this.primaryBorrowerAddressId,
    this.primaryBorrowerAddressType,
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.city,
    this.state,
    this.createdDt,
    this.updatedDt,
    this.mainContact,
    this.invalidAddress,
  });

  factory ContactAddressModel.fromJson(Map<String, dynamic> json) =>
      _$ContactAddressModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactAddressModelToJson(this);
}
