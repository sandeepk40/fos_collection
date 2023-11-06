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

  AccountDetailsData(
      {this.loanAccountNumber, this.primaryBorrower, this.coBorrowers});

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

  @JsonKey(name: "officePhoneNo")
  late String? officePhoneNo;

  @JsonKey(name: "registeredAddress")
  late Address? registeredAddress;

  @JsonKey(name: "placeOfBusinessAddress")
  late Address? placeOfBusinessAddress;

  @JsonKey(name: "fatherName")
  late String? fatherName;

  @JsonKey(name: "permanentAddress")
  late Address? permanentAddress;

  @JsonKey(name: "currentAddress")
  late Address? currentAddress;

  @JsonKey(name: "officeAddress")
  late Address? officeAddress;

  @JsonKey(name: "mobileNumber")
  late String? mobileNumber;

  @JsonKey(name: "altMobileNumber")
  late String? altMobileNumber;

  @JsonKey(name: "segment")
  late String? segment;

  @JsonKey(name: "segmentSubType")
  late String? segmentSubType;

  PrimaryBorrower({
    this.photo = "",
    this.firstName = "",
    this.lastName = "",
    this.middleName = "",
    this.clusterId = "",
    this.fatherName = "",
    this.permanentAddress,
    this.currentAddress,
    this.officeAddress,
    this.mobileNumber = "",
    this.altMobileNumber = "",
    this.segment = "",
    this.segmentSubType = "",
    this.isIndividual = false,
    this.constitution = "",
    this.representativeDesignation = "",
    this.officePhoneNo = "",
    this.representativeEmail = "",
    this.representativeMobileNo = "",
    this.representativeName = "",
    this.entityName = "",
    this.placeOfBusinessAddress,
    this.registeredAddress,
  });
  factory PrimaryBorrower.fromJson(Map<String, dynamic> json) =>
      _$PrimaryBorrowerFromJson(json);

  Map<String, dynamic> toJson() => _$PrimaryBorrowerToJson(this);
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

  Address(
      {this.addressLine1 = "",
      this.addressLine2 = "",
      this.city = "",
      this.state = ""});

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
  @JsonKey(name: "permanentAddress")
  late Address? permanentAddress;
  @JsonKey(name: "currentAddress")
  late Address? currentAddress;
  @JsonKey(name: "mobilenumber")
  late String? mobileNumber;

  CoBorrowers(
      {this.firstName = "",
      this.lastName = "",
      this.middleName = "",
      this.permanentAddress,
      this.currentAddress,
      this.mobileNumber = ""});

  factory CoBorrowers.fromJson(Map<String, dynamic> json) =>
      _$CoBorrowersFromJson(json);

  Map<String, dynamic> toJson() => _$CoBorrowersToJson(this);
}
