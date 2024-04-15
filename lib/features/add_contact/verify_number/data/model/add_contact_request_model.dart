import "package:json_annotation/json_annotation.dart";
part "add_contact_request_model.g.dart";

@JsonSerializable()
class AddContactRequestModel {
  @JsonKey(name: "isAddContact")
  bool isAddContact;
  @JsonKey(name: "isPrimaryNumber")
  bool isPrimaryNumber;
  @JsonKey(name: "phoneType")
  String phoneType;
  @JsonKey(name: "contactType")
  String contactType;
  @JsonKey(name: "phoneNumber")
  String phoneNumber;
  @JsonKey(name: "alternateCount")
  int alternateCount;
  @JsonKey(name: "isPrimaryAddress")
  bool isPrimaryAddress;
  @JsonKey(name: "cifNumber")
  String cifNumber;
  @JsonKey(name: "accountDetailId")
  int accountDetailId;
  @JsonKey(name: "cityId")
  int cityId;
  @JsonKey(name: "city")
  String city;
  @JsonKey(name: "countryId")
  int countryId;
  @JsonKey(name: "country")
  String country;
  @JsonKey(name: "source")
  String source;
  @JsonKey(name: "stateId")
  int stateId;
  @JsonKey(name: "state")
  String state;
  @JsonKey(name: "zipCode")
  String zipCode;
  @JsonKey(name: "addressLine1")
  String addressLine1;
  @JsonKey(name: "addressLine2")
  String addressLine2;
  @JsonKey(name: "addressLine3")
  String addressLine3;
  @JsonKey(name: "addressType")
  String addressType;

  AddContactRequestModel({
    required this.isAddContact,
    required this.isPrimaryNumber,
    required this.phoneType,
    required this.contactType,
    required this.phoneNumber,
    required this.alternateCount,
    required this.isPrimaryAddress,
    required this.cifNumber,
    required this.accountDetailId,
    required this.cityId,
    required this.city,
    required this.countryId,
    required this.country,
    required this.source,
    required this.stateId,
    required this.state,
    required this.zipCode,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressLine3,
    required this.addressType,
  });

  factory AddContactRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AddContactRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddContactRequestModelToJson(this);
}
