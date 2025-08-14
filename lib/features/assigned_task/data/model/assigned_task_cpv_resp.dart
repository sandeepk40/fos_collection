import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part '../model/assigned_task_cpv_resp.g.dart';

@JsonSerializable()
class AssignedTaskCPVResp {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  final List<AssignedTaskCPVDetails>? cpvList;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AssignedTaskCPVResp({
    this.status,
    this.cpvList,
    this.errorCode,
    this.errorResponse,
  });

  factory AssignedTaskCPVResp.fromJson(Map<String, dynamic> json) =>
      _$AssignedTaskCPVRespFromJson(json);

  Map<String, dynamic> toJson() => _$AssignedTaskCPVRespToJson(this);
}

@JsonSerializable()
class AssignedTaskCPVDetails {
  @JsonKey(name: "customerId")
  String? customerId;

  @JsonKey(name: "firstName")
  String? firstName;

  @JsonKey(name: "middleName")
  String? middleName;

  @JsonKey(name: "lastName")
  String? lastName;

  @JsonKey(name: "mobileNumber")
  String? mobileNumber;

  @JsonKey(name: "customerType")
  String? customerType;

  @JsonKey(name: "addresses")
  final List<AssignedAddressesDetails>? addresses;

  AssignedTaskCPVDetails({
    this.customerId,
    this.firstName,
    this.middleName,
    this.lastName,
    this.mobileNumber,
    this.customerType,
    this.addresses,
  });

  factory AssignedTaskCPVDetails.fromJson(Map<String, dynamic> json) =>
      _$AssignedTaskCPVDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AssignedTaskCPVDetailsToJson(this);
}

@JsonSerializable()
class AssignedAddressesDetails {
  @JsonKey(name: "cpvId")
  String? cpvId;

  @JsonKey(name: "addressType")
  String? addressType;

  @JsonKey(name: "addressLine1")
  String? addressLine1;

  @JsonKey(name: "addressLine2")
  String? addressLine2;

  @JsonKey(name: "addressLine3")
  String? addressLine3;

  @JsonKey(name: "city")
  String? city;

  @JsonKey(name: "taluka")
  String? taluka;

  @JsonKey(name: "district")
  String? district;

  @JsonKey(name: "state")
  String? state;

  @JsonKey(name: "pincode")
  String? pincode;

  @JsonKey(name: "cityCode")
  String? cityCode;

  @JsonKey(name: "talukCode")
  String? talukCode;

  @JsonKey(name: "cpvStatus")
  String? cpvStatus;

  @JsonKey(name: "assignerRemark")
  String? assignerRemark;

  @JsonKey(name: "assignerName")
  String? assignerName;

  @JsonKey(name: "assignerMobileNumber")
  String? assignerMobileNumber;

  @JsonKey(name: "assigneeName")
  String? assigneeName;

  @JsonKey(name: "assigneeMobileNumber")
  String? assigneeMobileNumber;

  AssignedAddressesDetails({
    this.cpvId,
    this.addressType,
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.city,
    this.taluka,
    this.district,
    this.state,
    this.pincode,
    this.cityCode,
    this.talukCode,
    this.cpvStatus,
    this.assignerRemark,
    this.assigneeName,
    this.assigneeMobileNumber,
  });

  factory AssignedAddressesDetails.fromJson(Map<String, dynamic> json) =>
      _$AssignedAddressesDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AssignedAddressesDetailsToJson(this);
}