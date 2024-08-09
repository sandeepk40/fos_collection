import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "disposition_history_details_res_model.g.dart";

@JsonSerializable()
class DispositionHistoryDetailsRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late HistoryDataRes? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  DispositionHistoryDetailsRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory DispositionHistoryDetailsRespModel.fromJson(
          Map<String, dynamic> json) =>
      _$DispositionHistoryDetailsRespModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DispositionHistoryDetailsRespModelToJson(this);
}

@JsonSerializable()
class HistoryDataRes {
  @JsonKey(name: "dispositionHistoryDetails")
  final HistoryDetailsModel dispositionHistoryDetails;

  HistoryDataRes({required this.dispositionHistoryDetails});

  factory HistoryDataRes.fromJson(Map<String, dynamic> json) =>
      _$HistoryDataResFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryDataResToJson(this);
}

@JsonSerializable()
class HistoryDetailsModel {
  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  final String loanAccountNumber;

  @JsonKey(name: "personContacted", defaultValue: "")
  final String personContacted;

  @JsonKey(name: "referenceNumber", defaultValue: "")
  final String referenceNumber;

  @JsonKey(name: "modeOfContact", defaultValue: "")
  final String modeOfContact;

  @JsonKey(name: "creationDate", defaultValue: "")
  final String creationDate;

  @JsonKey(name: "disposition", defaultValue: "")
  final String disposition;

  @JsonKey(name: "subDisposition", defaultValue: "")
  final String subDisposition;

  @JsonKey(name: "actionCode", defaultValue: "")
  final String actionCode;

  @JsonKey(name: "ptpAmount", defaultValue: 0.0)
  final double ptpAmount;

  @JsonKey(name: "ptpDate", defaultValue: "")
  final String ptpDate;

  @JsonKey(name: "followUpDate", defaultValue: "")
  final String followUpDate;

  @JsonKey(name: "contactNumber", defaultValue: "")
  final String contactNumber;

  @JsonKey(name: "visitTypeProof", defaultValue: "")
  final String visitTypeProof;

  @JsonKey(name: "mentionText", defaultValue: "")
  final String mentionText;

  @JsonKey(name: "contactAddress", defaultValue: "")
  final String contactAddress;

  @JsonKey(name: "comments", defaultValue: "")
  final String comments;

  @JsonKey(name: "deathCertificate", defaultValue: "")
  final String deathCertificate;

  @JsonKey(name: "latitude", defaultValue: 0.0)
  final double latitude;

  @JsonKey(name: "longitude", defaultValue: 0.0)
  final double longitude;

  @JsonKey(name: "time", defaultValue: "")
  final String time;

  @JsonKey(name: "vehicleIsWith", defaultValue: "")
  final String vehicleIsWith;

  @JsonKey(name: "enableSRVisit", defaultValue: false)
  final bool enableSRVisit;

  @JsonKey(name: "vehicleSeen", defaultValue: false)
  final bool vehicleSeen;

  @JsonKey(name: "firSeen", defaultValue: false)
  final bool firSeen;

  @JsonKey(name: "insuranceClaimSeen", defaultValue: false)
  final bool insuranceClaimSeen;

  @JsonKey(name: "dispositionDocuments", defaultValue: [])
  final List<DispositionDocuments> dispositionDocuments;

  HistoryDetailsModel({
    required this.loanAccountNumber,
    required this.personContacted,
    required this.referenceNumber,
    required this.modeOfContact,
    required this.creationDate,
    required this.disposition,
    required this.subDisposition,
    required this.actionCode,
    required this.ptpAmount,
    required this.ptpDate,
    required this.followUpDate,
    required this.contactNumber,
    required this.contactAddress,
    required this.comments,
    required this.deathCertificate,
    required this.latitude,
    required this.longitude,
    required this.vehicleIsWith,
    required this.time,
    required this.visitTypeProof,
    required this.mentionText,
    required this.dispositionDocuments,
    required this.enableSRVisit,
    required this.firSeen,
    required this.insuranceClaimSeen,
    required this.vehicleSeen,
  });

  factory HistoryDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$HistoryDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryDetailsModelToJson(this);
}

@JsonSerializable()
class DispositionDocuments {
  @JsonKey(name: "documentType", defaultValue: "")
  final String documentType;

  @JsonKey(name: "documents", defaultValue: [])
  final List<Documents> documents;

  DispositionDocuments(this.documentType, this.documents);

  factory DispositionDocuments.fromJson(Map<String, dynamic> json) =>
      _$DispositionDocumentsFromJson(json);

  Map<String, dynamic> toJson() => _$DispositionDocumentsToJson(this);
}

@JsonSerializable()
class Documents {
  @JsonKey(name: "name", defaultValue: "")
  final String name;

  @JsonKey(name: "createdDate", defaultValue: "")
  final String createdDate;

  @JsonKey(name: "documentVersionId", defaultValue: "")
  final String documentVersionId;

  Documents(this.name, this.createdDate, this.documentVersionId);

  factory Documents.fromJson(Map<String, dynamic> json) =>
      _$DocumentsFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentsToJson(this);
}
