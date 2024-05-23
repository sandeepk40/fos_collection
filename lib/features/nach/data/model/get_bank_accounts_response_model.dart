import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "get_bank_accounts_response_model.g.dart";

@JsonSerializable()
class GetBankAccountsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late GetBankAccountsDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  GetBankAccountsResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory GetBankAccountsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetBankAccountsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetBankAccountsResponseModelToJson(this);
}

@JsonSerializable()
class GetBankAccountsDataModel {
  @JsonKey(name: "bankAccounts", defaultValue: [])
  List<GetBankAccountsData>? bankAccounts;

  GetBankAccountsDataModel({
    this.bankAccounts,
  });

  factory GetBankAccountsDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetBankAccountsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetBankAccountsDataModelToJson(this);
}

@JsonSerializable()
class GetBankAccountsData {
  @JsonKey(name: "customerType", defaultValue: "")
  String? customerType;
  @JsonKey(name: "ifscCode", defaultValue: "")
  String? ifscCode;
  @JsonKey(name: "bankName", defaultValue: "")
  String? bankName;
  @JsonKey(name: "accountNumber", defaultValue: "")
  String? accountNumber;
  @JsonKey(name: "accountHolderName", defaultValue: "")
  String? accountHolderName;
  @JsonKey(name: "accountType", defaultValue: "")
  String? accountType;
  @JsonKey(name: "isRegistered", defaultValue: null)
  bool? isRegistered;
  @JsonKey(name: "nachStatus", defaultValue: "")
  String? nachStatus;
  @JsonKey(name: "nameMatchedPercent", defaultValue: "")
  String? nameMatchedPercent;
  @JsonKey(name: "bankAccountDetailsId", defaultValue: 0)
  int? bankAccountDetailsId;
  @JsonKey(name: "updatedAtContract", defaultValue: false)
  bool? updatedAtContract;

  GetBankAccountsData(
      {this.customerType,
      this.ifscCode,
      this.bankName,
      this.accountNumber,
      this.accountHolderName,
      this.accountType,
      this.isRegistered,
      this.nachStatus,
      this.nameMatchedPercent,
      this.bankAccountDetailsId,
      this.updatedAtContract});

  factory GetBankAccountsData.fromJson(Map<String, dynamic> json) =>
      _$GetBankAccountsDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetBankAccountsDataToJson(this);
}
