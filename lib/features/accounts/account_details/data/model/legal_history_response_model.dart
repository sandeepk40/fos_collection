import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "legal_history_response_model.g.dart";

@JsonSerializable()
class LegalHistoryResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  String? status;

  @JsonKey(name: "data")
  LegalHistoryData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LegalHistoryResponseModel(
      {this.status, this.data, this.errorCode, this.errorResponse});

  factory LegalHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LegalHistoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LegalHistoryResponseModelToJson(this);
}

@JsonSerializable()
class LegalHistoryData {
  @JsonKey(name: "errorCode", defaultValue: "")
  String? errorCode;

  @JsonKey(name: "errorMsg", defaultValue: "")
  String? errorMsg;

  @JsonKey(name: "result")
  LegalHistoryResult? result;

  LegalHistoryData({this.errorCode, this.errorMsg, this.result});

  factory LegalHistoryData.fromJson(Map<String, dynamic> json) =>
      _$LegalHistoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$LegalHistoryDataToJson(this);
}

@JsonSerializable()
class LegalHistoryResult {
  @JsonKey(name: "result", defaultValue: [])
  List<Result>? result;

  @JsonKey(name: "id", defaultValue: 0)
  int? id;

  @JsonKey(name: "exception", defaultValue: "")
  String? exception;

  @JsonKey(name: "status", defaultValue: 0)
  int? status;

  @JsonKey(name: "creationOptions", defaultValue: 0)
  int? creationOptions;

  @JsonKey(name: "asyncState", defaultValue: "")
  String? asyncState;

  @JsonKey(name: "completed", defaultValue: false)
  bool? completed;

  @JsonKey(name: "canceled", defaultValue: false)
  bool? canceled;

  @JsonKey(name: "faulted", defaultValue: false)
  bool? faulted;

  @JsonKey(name: "completedSuccessfully", defaultValue: false)
  bool? completedSuccessfully;

  LegalHistoryResult(
      {this.result,
      this.id,
      this.exception,
      this.status,
      this.creationOptions,
      this.asyncState,
      this.completed,
      this.canceled,
      this.faulted,
      this.completedSuccessfully});

  factory LegalHistoryResult.fromJson(Map<String, dynamic> json) =>
      _$LegalHistoryResultFromJson(json);

  Map<String, dynamic> toJson() => _$LegalHistoryResultToJson(this);
}

@JsonSerializable()
class Result {
  @JsonKey(name: "containerKey", defaultValue: "")
  String? containerKey;

  @JsonKey(name: "fileName", defaultValue: "")
  String? fileName;

  @JsonKey(name: "fileData", defaultValue: "")
  String? fileData;

  @JsonKey(name: "metatags")
  MetaTags? metaTags;

  Result({this.containerKey, this.fileName, this.fileData, this.metaTags});

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

@JsonSerializable()
class MetaTags {
  @JsonKey(name: "fileData", defaultValue: "")
  String? absDocId;

  @JsonKey(name: "active", defaultValue: "")
  String? active;

  @JsonKey(name: "docCntrlNo", defaultValue: "")
  String? docCntrlNo;

  @JsonKey(name: "docSubType", defaultValue: "")
  String? docSubType;

  @JsonKey(name: "docType", defaultValue: "")
  String? docType;

  @JsonKey(name: "process", defaultValue: "")
  String? process;

  @JsonKey(name: "product", defaultValue: "")
  String? product;

  @JsonKey(name: "yyyymm", defaultValue: "")
  String? yyyymm;

  MetaTags(
      {this.absDocId,
      this.active,
      this.docCntrlNo,
      this.docSubType,
      this.docType,
      this.process,
      this.product,
      this.yyyymm});

  factory MetaTags.fromJson(Map<String, dynamic> json) =>
      _$MetaTagsFromJson(json);

  Map<String, dynamic> toJson() => _$MetaTagsToJson(this);
}
