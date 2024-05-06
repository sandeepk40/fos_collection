import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "srp_response_model.g.dart";

@JsonSerializable()
class SRPResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late SRPResponseDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  SRPResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SRPResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SRPResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SRPResponseModelToJson(this);
}

@JsonSerializable()
class SRPResponseDataModel {
  @JsonKey(name: "count", defaultValue: 0)
  num? count;

  @JsonKey(name: "srpAccountDetails", defaultValue: [])
  List<SRPAccountDetailsData>? srpAccountDetails;

  SRPResponseDataModel({
    this.srpAccountDetails,
  });

  factory SRPResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$SRPResponseDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$SRPResponseDataModelToJson(this);
}

@JsonSerializable()
class SRPAccountDetailsData {
  @JsonKey(name: "address", defaultValue: "")
  String? address;
  @JsonKey(name: "latitude", defaultValue: "")
  String? latitude;
  @JsonKey(name: "longitude", defaultValue: "")
  String? longitude;
  @JsonKey(name: "account", defaultValue: [])
  List<SRPAccountsListData>? srpAccountList;

  SRPAccountDetailsData(
      {this.address, this.latitude, this.longitude, this.srpAccountList});

  factory SRPAccountDetailsData.fromJson(Map<String, dynamic> json) =>
      _$SRPAccountDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$SRPAccountDetailsDataToJson(this);
}

@JsonSerializable()
class SRPAccountsListData {
  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  final String loanAccountNumber;

  @JsonKey(name: "accountType", defaultValue: "")
  final String accountType;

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

  @JsonKey(name: "chequeReturnCharges", defaultValue: 0.0)
  final double? chequeReturnCharges;

  @JsonKey(name: "legalCharges", defaultValue: 0.0)
  final double? legalCharges;

  @JsonKey(name: "vehicleReleaseCharges", defaultValue: 0.0)
  final double? vehicleReleaseCharges;

  @JsonKey(name: "cashHandlingCharges", defaultValue: 0.0)
  final double? cashHandlingCharges;

  @JsonKey(name: "aic", defaultValue: 0.0)
  final double? aic;

  @JsonKey(name: "totalOutstanding", defaultValue: 0.0)
  final double? totalOutstanding;

  @JsonKey(name: "currentDemand", defaultValue: 0.0)
  final double? currentDemand;

  @JsonKey(name: "riskRating", defaultValue: "")
  final String? riskRating;

  @JsonKey(name: "openingDPD", defaultValue: "")
  final String? openingDPD;

  @JsonKey(name: "isCCReferred", defaultValue: false)
  final bool? isCCReferred;

  @JsonKey(name: "dueDate", defaultValue: "")
  final String? dueDate;

  @JsonKey(name: "badDebtDate", defaultValue: "")
  final String? badDebtDate;

  @JsonKey(name: "lastEMIDate", defaultValue: "")
  final String? lastEMIDate;

  @JsonKey(name: "disposalLossAmount", defaultValue: 0.0)
  final double? disposalLossAmount;

  @JsonKey(name: "dlDate", defaultValue: "")
  final String? dlDate;

  @JsonKey(name: "currentDPD", defaultValue: "")
  final String? currentDPD;

  @JsonKey(name: "accountStatus", defaultValue: "")
  final String? accountStatus;

  @JsonKey(name: "disposalLossDate", defaultValue: "")
  final String? disposalLossDate;

  @JsonKey(name: "isAllocatedUser", defaultValue: false)
  final bool? allocatedUser;

  @JsonKey(name: "isAllocatedToMyReportee", defaultValue: false)
  final bool? isAllocatedToMyReportee;

  @JsonKey(name: "isIndivdual", defaultValue: true)
  final bool? isIndividual;

  @JsonKey(name: "isFollowup", defaultValue: false)
  final bool? isFollowup;

  @JsonKey(name: "isPTP", defaultValue: false)
  final bool? isPTP;

  @JsonKey(name: "is3BrokenPTP", defaultValue: false)
  final bool? is3BrokenPTP;

  @JsonKey(name: "isCycleDue", defaultValue: false)
  final bool? isCycleDue;

  @JsonKey(name: "entityName", defaultValue: "")
  final String? entityName;

  @JsonKey(name: "clusterId", defaultValue: "")
  late String? clusterId;

  @JsonKey(name: "contactNumber", defaultValue: [])
  final List<ContactNumberListModel>? contactNumberList;

  @JsonKey(name: "branchCode", defaultValue: "")
  late String? loanAccountBranchCode;

  SRPAccountsListData(
      {required this.loanAccountNumber,
      required this.accountType,
      this.firstName,
      this.middleName,
      this.fatherName,
      this.lastName,
      this.accountStatus,
      this.overdueDemand,
      this.currentDemand,
      this.riskRating,
      this.openingDPD,
      this.currentDPD,
      this.isCCReferred,
      this.dueDate,
      this.badDebtDate,
      this.lastEMIDate,
      this.dlDate,
      this.disposalLossAmount,
      this.disposalLossDate,
      this.allocatedUser,
      this.isAllocatedToMyReportee,
      this.totalOutstanding,
      this.chequeReturnCharges,
      this.vehicleReleaseCharges,
      this.cashHandlingCharges,
      this.legalCharges,
      this.aic,
      this.entityName,
      this.isIndividual,
      this.isFollowup,
      this.isPTP,
      this.isCycleDue,
      this.clusterId,
      this.contactNumberList,
      this.loanAccountBranchCode,
      this.is3BrokenPTP});

  factory SRPAccountsListData.fromJson(Map<String, dynamic> json) =>
      _$SRPAccountsListDataFromJson(json);

  Map<String, dynamic> toJson() => _$SRPAccountsListDataToJson(this);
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

  @JsonKey(
    name: "isMobileNo",
    defaultValue: false,
  )
  final bool? isMobileNo;

  ContactNumberListModel(
      {this.primaryBorrowerContactNumberId,
      this.primaryBorrowerContactNumberType,
      this.contactNumber,
      this.invalidContactNumber,
      this.isMobileNo});

  factory ContactNumberListModel.fromJson(Map<String, dynamic> json) =>
      _$ContactNumberListModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactNumberListModelToJson(this);
}
