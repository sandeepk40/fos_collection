import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "disposition_history_res_model.g.dart";

@JsonSerializable()
class DispositionHistoryRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data", defaultValue: [])
  late List<DispositionHistoryModel>? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  DispositionHistoryRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory DispositionHistoryRespModel.fromJson(Map<String, dynamic> json) =>
      _$DispositionHistoryRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$DispositionHistoryRespModelToJson(this);
}

@JsonSerializable()
class DispositionHistoryModel {
  @JsonKey(name: "referenceNumber", defaultValue: "")
  final String referenceNumber;

  @JsonKey(name: "modeOfContact", defaultValue: "")
  final String modeOfContact;

  @JsonKey(name: "creationDate", defaultValue: "")
  final String creationDate;

  @JsonKey(name: "disposition", defaultValue: "")
  final String disposition;

  @JsonKey(name: "subDisposition", defaultValue: "")
  final String? subDisposition;

  @JsonKey(name: "actionCode", defaultValue: "")
  final String actionCode;

  DispositionHistoryModel(
      {required this.referenceNumber,
      required this.modeOfContact,
      required this.disposition,
      this.subDisposition,
      required this.creationDate,
      required this.actionCode});

  factory DispositionHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$DispositionHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$DispositionHistoryModelToJson(this);
}
