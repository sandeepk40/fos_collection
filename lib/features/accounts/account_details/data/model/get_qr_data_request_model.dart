import "package:json_annotation/json_annotation.dart";
part "get_qr_data_request_model.g.dart";

@JsonSerializable()
class GetQRDataRequestModel {
  @JsonKey(name: "EncryptionValue")
  late EncryptionValue? encryptionValue;
  GetQRDataRequestModel({
    required this.encryptionValue,
  });
  factory GetQRDataRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GetQRDataRequestModelFromJson(json);
  Map<String, dynamic> toJson() => _$GetQRDataRequestModelToJson(this);
}

@JsonSerializable()
class EncryptionValue {
  @JsonKey(name: "RefType", defaultValue: "")
  late String refType;
  @JsonKey(name: "RefNo", defaultValue: "")
  late String refNo;
  @JsonKey(name: "HeaderKey", defaultValue: "")
  late String headerKey;
  EncryptionValue({
    required this.refType,
    required this.refNo,
    required this.headerKey,
  });
  factory EncryptionValue.fromJson(Map<String, dynamic> json) =>
      _$EncryptionValueFromJson(json);
  Map<String, dynamic> toJson() => _$EncryptionValueToJson(this);
}
