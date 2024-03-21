import "package:json_annotation/json_annotation.dart";
part "update_receipt_status_request_model.g.dart";

@JsonSerializable()
class UpdateReceiptStatusRequestModel {
  @JsonKey(name: "receiptIds")
  List<String>? receiptIds;

  UpdateReceiptStatusRequestModel({this.receiptIds});

  Map<String, dynamic> toJson() =>
      _$UpdateReceiptStatusRequestModelToJson(this);
}
