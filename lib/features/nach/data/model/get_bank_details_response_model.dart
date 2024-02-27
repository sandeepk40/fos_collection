import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "get_bank_details_response_model.g.dart";

@JsonSerializable()
class GetBankDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late GetBankDetailsDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  GetBankDetailsResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory GetBankDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetBankDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetBankDetailsResponseModelToJson(this);
}

@JsonSerializable()
class GetBankDetailsDataModel {
  @JsonKey(name: "bankAccounts", defaultValue: [])
  List<GetBankDetailsData>? bankAccounts;

  GetBankDetailsDataModel({
    this.bankAccounts,
  });

  factory GetBankDetailsDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetBankDetailsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetBankDetailsDataModelToJson(this);
}

@JsonSerializable()
class GetBankDetailsData {
  @JsonKey(name: "hpaNo", defaultValue: "")
  String? hpaNo;
  @JsonKey(name: "customerType", defaultValue: "")
  String? customerType;
  @JsonKey(name: "ifscCode", defaultValue: "")
  String? ifscCode;
  @JsonKey(name: "bankName", defaultValue: "")
  String? bankName;
  @JsonKey(name: "accountNumber", defaultValue: 0)
  num? accountNumber;
  @JsonKey(name: "accountHolderName", defaultValue: "")
  String? accountHolderName;
  @JsonKey(name: "accountType", defaultValue: "")
  String? accountType;
  @JsonKey(name: "isRegistered", defaultValue: false)
  bool? isRegistered;
  @JsonKey(name: "status", defaultValue: "")
  String? status;
  @JsonKey(name: "isNameMatched", defaultValue: false)
  bool? isNameMatched;
  GetBankDetailsData(
      {this.hpaNo,
      this.customerType,
      this.ifscCode,
      this.bankName,
      this.accountNumber,
      this.accountHolderName,
      this.accountType,
      this.isRegistered,
      this.status,
      this.isNameMatched});

  factory GetBankDetailsData.fromJson(Map<String, dynamic> json) =>
      _$GetBankDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetBankDetailsDataToJson(this);
}
