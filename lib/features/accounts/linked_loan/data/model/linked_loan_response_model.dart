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

  @JsonKey(name: "linkedLoanDetails", defaultValue: [])
  late List<LinkedLoanItemModel> linkedLoans;

  @JsonKey(name: "primaryBorrowerContactNumberList", defaultValue: [])
  late List<PrimaryBorrowerContactNumberList>? contactNumberList;

  LinkedLoanDataModel(
      {this.customerName, this.totalNoOfAccounts, this.contactNumberList});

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

  @JsonKey(name: "executiveFirstName", defaultValue: "")
  late String? executiveFirstName;

  @JsonKey(name: "executiveLastName", defaultValue: "")
  late String? executiveLastName;

  @JsonKey(name: "allocationUser", defaultValue: "")
  late String? allocationUser;

  @JsonKey(name: "executiveContactNumber", defaultValue: "")
  late String? executiveContactNumber;

  @JsonKey(name: "dispositionAlert", defaultValue: "")
  late String? dispositionAlert;

  @JsonKey(name: "dispositionAlertDate", defaultValue: "")
  late String? dispositionAlertDate;

  LinkedLoanItemModel({
    this.contractStatus,
    this.updatesCount,
    this.lineOfBusiness,
    this.hpaNo,
    this.executiveFirstName,
    this.executiveLastName,
    this.allocationUser,
    this.executiveContactNumber,
    this.dispositionAlert,
    this.dispositionAlertDate,
  });

  factory LinkedLoanItemModel.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanItemModelToJson(this);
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
