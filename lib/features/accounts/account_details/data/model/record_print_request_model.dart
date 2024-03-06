import "package:json_annotation/json_annotation.dart";
part "record_print_request_model.g.dart";

@JsonSerializable()
class RecordPrintRequestModel {
  @JsonKey(name: "hpaNo")
  late String hpaNo;

  @JsonKey(name: "receiptNo")
  late String receiptNo;

  @JsonKey(name: "amount")
  late String amount;

  @JsonKey(name: "mode")
  late String mode;

  @JsonKey(name: "mobileNumber")
  late String mobileNumber;

  RecordPrintRequestModel({
    required this.hpaNo,
    required this.receiptNo,
    required this.amount,
    required this.mode,
    required this.mobileNumber,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecordPrintRequestModel &&
          runtimeType == other.runtimeType &&
          hpaNo == other.hpaNo &&
          receiptNo == other.receiptNo &&
          amount == other.amount &&
          mobileNumber == other.mobileNumber &&
          mode == other.mode;

  @override
  int get hashCode =>
      hpaNo.hashCode ^
      receiptNo.hashCode ^
      amount.hashCode ^
      mobileNumber.hashCode ^
      mode.hashCode;

  factory RecordPrintRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPrintRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPrintRequestModelToJson(this);
}
