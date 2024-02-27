import "package:json_annotation/json_annotation.dart";
part "get_bank_details_request_model.g.dart";

@JsonSerializable()
class GetBankDetailsRequestModel {
  @JsonKey(name: "hpaNo")
  String? hpaNumber;

  GetBankDetailsRequestModel({this.hpaNumber});

  Map<String, dynamic> toJson() => _$GetBankDetailsRequestModelToJson(this);
}
