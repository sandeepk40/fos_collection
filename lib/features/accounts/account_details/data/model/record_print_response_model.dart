import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "record_print_response_model.g.dart";

@JsonSerializable()
class RecordPrintResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  RecordPrintResponseModel({
    required this.status,
    this.errorCode,
    this.errorResponse,
  });

  factory RecordPrintResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RecordPrintResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecordPrintResponseModelToJson(this);
}
