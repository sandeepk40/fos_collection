import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "receipt_number_res_model.g.dart";

@JsonSerializable(explicitToJson: true)
class ReceiptNumberResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late ReceiptNumberResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ReceiptNumberResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ReceiptNumberResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReceiptNumberResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptNumberResponseModelToJson(this);
}

@JsonSerializable()
class ReceiptNumberResponseData {
  @JsonKey(name: "receiptNumbers")
  ReceiptNumberResponseDataDetail? receiptNumbers;

  ReceiptNumberResponseData({required this.receiptNumbers});

  factory ReceiptNumberResponseData.fromJson(Map<String, dynamic> json) =>
      _$ReceiptNumberResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptNumberResponseDataToJson(this);
}

@JsonSerializable()
class ReceiptNumberResponseDataDetail {
  @JsonKey(name: "AUTOFIN", defaultValue: [])
  List<String>? autoFin;

  @JsonKey(name: "FINNONE", defaultValue: [])
  List<String>? finnOne;

  ReceiptNumberResponseDataDetail({this.autoFin, this.finnOne});

  factory ReceiptNumberResponseDataDetail.fromJson(Map<String, dynamic> json) =>
      _$ReceiptNumberResponseDataDetailFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ReceiptNumberResponseDataDetailToJson(this);
}
