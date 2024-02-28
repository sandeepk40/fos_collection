import "package:json_annotation/json_annotation.dart";
part "get_bank_accounts_request_model.g.dart";

@JsonSerializable()
class GetBankAccountsRequestModel {
  @JsonKey(name: "hpaNo")
  String? hpaNumber;

  GetBankAccountsRequestModel({this.hpaNumber});

  Map<String, dynamic> toJson() => _$GetBankAccountsRequestModelToJson(this);
}
