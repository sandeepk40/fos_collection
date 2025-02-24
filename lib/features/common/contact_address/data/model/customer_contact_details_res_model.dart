import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "customer_contact_details_res_model.g.dart";

@JsonSerializable(explicitToJson: true)
class CustomerContactDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  CustomerContactAddressDetails? customerContactAddressDetails;

  CustomerContactDetailsResponseModel(
      {required this.status,
      this.errorCode,
      this.errorResponse,
      this.customerContactAddressDetails});

  factory CustomerContactDetailsResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$CustomerContactDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CustomerContactDetailsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CustomerContactAddressDetails {
  CustomerContactAddressDetails(
      {this.customerContactDetails, this.customerAddressDetails});

  @JsonKey(name: "customerContactDetails", defaultValue: null)
  late List<CustomerContactDetails>? customerContactDetails;

  @JsonKey(name: "customerAddressDetails", defaultValue: null)
  late List<CustomerAddressDetails>? customerAddressDetails;

  factory CustomerContactAddressDetails.fromJson(Map<String, dynamic> json) =>
      _$CustomerContactAddressDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerContactAddressDetailsToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CustomerContactDetails {
  @JsonKey(name: "contactid", defaultValue: 0)
  late int? contactid;

  @JsonKey(name: "loanaccountnumber", defaultValue: "")
  late String? loanaccountnumber;

  @JsonKey(name: "clusterId", defaultValue: "")
  late String? clusterId;

  @JsonKey(name: "phoneNumber", defaultValue: "")
  late String? phoneNumber;

  @JsonKey(name: "phoneType", defaultValue: "")
  late String? phoneType;

  @JsonKey(name: "isMobileNo", defaultValue: false)
  late bool? isMobileNo;

  @JsonKey(name: "isContactInvalid", defaultValue: false)
  late bool? isContactInvalid;

  @JsonKey(name: "createdDt", defaultValue: "")
  late String? createdDt;

  @JsonKey(name: "updatedDt", defaultValue: "")
  late String? updatedDt;

  @JsonKey(name: "isUnverified", defaultValue: false)
  late bool? isUnverified;

  CustomerContactDetails({
    this.phoneNumber,
    this.loanaccountnumber,
    this.clusterId,
    this.contactid,
    this.createdDt,
    this.isContactInvalid,
    this.isMobileNo,
    this.phoneType,
    this.updatedDt,
    this.isUnverified,
  });

  factory CustomerContactDetails.fromJson(Map<String, dynamic> json) =>
      _$CustomerContactDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerContactDetailsToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CustomerAddressDetails {
  @JsonKey(name: "addressId", defaultValue: 0)
  late int? addressId;

  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  late String? loanAccountNumber;

  @JsonKey(name: "clusterId", defaultValue: "")
  late String? clusterId;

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

  @JsonKey(name: "zipCode", defaultValue: "")
  late String? zipCode;

  @JsonKey(name: "addressType", defaultValue: "")
  late String? addressType;

  @JsonKey(name: "createdDt", defaultValue: "")
  late String? createdDt;

  @JsonKey(name: "updateddt", defaultValue: "")
  late String? updateddt;

  @JsonKey(name: "isAdressInvalid", defaultValue: false)
  late bool? isAdressInvalid;

  CustomerAddressDetails(
      {this.createdDt,
      this.clusterId,
      this.state,
      this.addressLine1,
      this.addressLine2,
      this.addressLine3,
      this.city,
      this.addressType,
      this.loanAccountNumber,
      this.zipCode,
      this.addressId,
      this.isAdressInvalid,
      this.updateddt});

  factory CustomerAddressDetails.fromJson(Map<String, dynamic> json) =>
      _$CustomerAddressDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerAddressDetailsToJson(this);
}
