import "package:json_annotation/json_annotation.dart";
part "add_contact_request_model.g.dart";

@JsonSerializable()
class AddContactRequestModel {
  @JsonKey(name: "isPrimaryNumber")
  bool? isPrimaryNumber;
  @JsonKey(name: "primaryAddress")
  bool? primaryAddress;
  @JsonKey(name: "isAddContact")
  bool? isAddContact;
  @JsonKey(name: "city")
  String? city;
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
  @JsonKey(name: "addressType")
  String? addressType;
  @JsonKey(name: "cityCode")
  String? cityCode;
  @JsonKey(name: "hpaNo")
  String? hpaNo;

  AddContactRequestModel({
    this.isPrimaryNumber,
    this.primaryAddress,
    this.isAddContact,
    this.city,
    this.state,
    this.zipCode,
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.phoneNumber,
    this.addressType,
    this.cityCode,
    this.hpaNo,
  });

  factory AddContactRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AddContactRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddContactRequestModelToJson(this);
}
