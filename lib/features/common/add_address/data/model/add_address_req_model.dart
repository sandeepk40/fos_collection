import "package:json_annotation/json_annotation.dart";

part "add_address_req_model.g.dart";

@JsonSerializable()
class AddAddressRequestModel {
  @JsonKey(name: "isPrimaryNumber")
  bool? isPrimaryNumber;

  @JsonKey(name: "isPrimaryAddress")
  bool? isPrimaryAddress;

  @JsonKey(name: "isAddContact")
  bool? isAddContact;

  @JsonKey(name: "city")
  String? city;

  @JsonKey(name: "latitude")
  String? latitude;

  @JsonKey(name: "longitude")
  String? longitude;

  @JsonKey(name: "state")
  String? state;

  @JsonKey(name: "zipCode")
  String? zipCode;

  @JsonKey(name: "addressLine1")
  String? addressLine1;

  @JsonKey(name: "addressLine2")
  String? addressLine2;

  @JsonKey(name: "addressLine3")
  String? addressLine3;

  @JsonKey(name: "phoneNumber")
  String? phoneNumber;

  @JsonKey(name: "cityCode")
  String? cityCode;

  @JsonKey(name: "hpaNo")
  String? hpaNo;

  @JsonKey(name: "addressType")
  String? addressType;

  @JsonKey(name: "contactType")
  String? contactType;

  @JsonKey(name: "taluka")
  String? taluka;

  @JsonKey(name: "cifNumber")
  String? clusterId;

  @JsonKey(name: "email")
  String? email;

  @JsonKey(name: "isUnverified")
  bool? isUnverified;

  @JsonKey(name: "verify")
  bool? verify;

  AddAddressRequestModel({
    this.isPrimaryNumber,
    this.isPrimaryAddress,
    this.isAddContact,
    this.city,
    this.state,
    this.zipCode,
    this.addressType,
    this.contactType,
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.latitude,
    this.longitude,
    this.phoneNumber,
    this.cityCode,
    this.taluka,
    this.hpaNo,
    this.clusterId,
    this.email,
    this.isUnverified,
    this.verify,
  });

  factory AddAddressRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AddAddressRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddAddressRequestModelToJson(this);
}
