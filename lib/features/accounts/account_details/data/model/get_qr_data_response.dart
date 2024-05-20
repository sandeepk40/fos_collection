import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "get_qr_data_response.g.dart";

@JsonSerializable()
class GetQRDataResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;
  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;
  @JsonKey(name: "data")
  late Data? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;
  GetQRDataResponseModel({
    required this.status,
    this.errorCode,
    this.data,
    this.errorResponse,
  });
  factory GetQRDataResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetQRDataResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$GetQRDataResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "EncryptionValue", defaultValue: "")
  late String? encryptionValue;
  Data({this.encryptionValue});
  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}
