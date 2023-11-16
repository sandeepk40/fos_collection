import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "hpa_number_search_response_model.g.dart";

@JsonSerializable()
class HpaNumberSearchResponseModel {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late AccountDetails accountDetails;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  HpaNumberSearchResponseModel({
    required this.status,
    required this.accountDetails,
    this.errorCode = "",
    this.errorResponse,
  });

  factory HpaNumberSearchResponseModel.fromJson(Map<String, dynamic> json) =>
      _$HpaNumberSearchResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$HpaNumberSearchResponseModelToJson(this);
}

@JsonSerializable()
class AccountDetails {

  @JsonKey(name: "loanAccountNumber")
  String? loanAccountNumber;

  @JsonKey(name: "overDueAmount")
  late String? overDueAmount;

  @JsonKey(name: "legalInitiated")
  late String? legalInitiated;

  @JsonKey(name: "contactAddress")
  late List<AddressDetails>? contactAddress;

  @JsonKey(name: "contactNumber")
  late List<ContactDetails>? contactNumber;

  AccountDetails({this.loanAccountNumber,this.overDueAmount,this.contactAddress,this.contactNumber});

  factory AccountDetails.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsToJson(this);
}

@JsonSerializable()
class ContactDetails {

  @JsonKey(name: "phoneNumber")
  late String? phoneNumber;

  @JsonKey(name: "type")
  late String? type;

  ContactDetails({this.phoneNumber = "", this.type = ""});
  factory ContactDetails.fromJson(Map<String, dynamic> json) =>
      _$ContactDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ContactDetailsToJson(this);
}

@JsonSerializable()
class AddressDetails {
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

  AddressDetails(
      {this.addressLine1 = "",
        this.addressLine2 = "",
        this.city = "",
        this.state = "",
        this.type = ""});

  factory AddressDetails.fromJson(Map<String, dynamic> json) =>
      _$AddressDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AddressDetailsToJson(this);
}
