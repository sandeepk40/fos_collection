import "package:json_annotation/json_annotation.dart";
part "receipt_number_res_model.g.dart";

@JsonSerializable()
class ReceiptNumberResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late ReceiptNumberResponseData? data;

  ReceiptNumberResponseModel({required this.status, required this.data});

  factory ReceiptNumberResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReceiptNumberResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptNumberResponseModelToJson(this);
}

@JsonSerializable()
class ReceiptNumberResponseData {
  @JsonKey(name: "receiptNumbers", defaultValue: [])
  List<String> receiptNumbers;

  ReceiptNumberResponseData({required this.receiptNumbers});

  factory ReceiptNumberResponseData.fromJson(Map<String, dynamic> json) =>
      _$ReceiptNumberResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptNumberResponseDataToJson(this);
}
