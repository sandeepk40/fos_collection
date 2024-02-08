// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disposition_history_details_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DispositionHistoryDetailsRespModel _$DispositionHistoryDetailsRespModelFromJson(
        Map<String, dynamic> json) =>
    DispositionHistoryDetailsRespModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : HistoryDataRes.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DispositionHistoryDetailsRespModelToJson(
        DispositionHistoryDetailsRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

HistoryDataRes _$HistoryDataResFromJson(Map<String, dynamic> json) =>
    HistoryDataRes(
      dispositionHistoryDetails: HistoryDetailsModel.fromJson(
          json['dispositionHistoryDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HistoryDataResToJson(HistoryDataRes instance) =>
    <String, dynamic>{
      'dispositionHistoryDetails': instance.dispositionHistoryDetails,
    };

HistoryDetailsModel _$HistoryDetailsModelFromJson(Map<String, dynamic> json) =>
    HistoryDetailsModel(
      json['loanAccountNumber'] as String? ?? '',
      json['personContacted'] as String? ?? '',
      json['referenceNumber'] as String? ?? '',
      json['modeOfContact'] as String? ?? '',
      json['creationDate'] as String? ?? '',
      json['disposition'] as String? ?? '',
      json['subDisposition'] as String? ?? '',
      json['actionCode'] as String? ?? '',
      json['ptpAmount'] as int? ?? 0,
      json['ptpDate'] as String? ?? '',
      json['followUpDate'] as String? ?? '',
      json['contactNumber'] as String? ?? '',
      json['contactAddress'] as String? ?? '',
      json['comments'] as String? ?? '',
      json['deathCertificate'] as String? ?? '',
      (json['latitude'] as num?)?.toDouble() ?? 0.0,
      (json['longitude'] as num?)?.toDouble() ?? 0.0,
      json['vehicleIsWith'] as String? ?? '',
      json['time'] as String? ?? '',
      json['visitTypeProof'] as String? ?? '',
      json['mentionText'] as String? ?? '',
      (json['dispositionDocuments'] as List<dynamic>?)
              ?.map((e) =>
                  DispositionDocuments.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      json['enableSRVisit'] as bool? ?? false,
      json['firSeen'] as bool? ?? false,
      json['insuranceClaimSeen'] as bool? ?? false,
      json['vehicleSeen'] as bool? ?? false,
    );

Map<String, dynamic> _$HistoryDetailsModelToJson(
        HistoryDetailsModel instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'personContacted': instance.personContacted,
      'referenceNumber': instance.referenceNumber,
      'modeOfContact': instance.modeOfContact,
      'creationDate': instance.creationDate,
      'disposition': instance.disposition,
      'subDisposition': instance.subDisposition,
      'actionCode': instance.actionCode,
      'ptpAmount': instance.ptpAmount,
      'ptpDate': instance.ptpDate,
      'followUpDate': instance.followUpDate,
      'contactNumber': instance.contactNumber,
      'visitTypeProof': instance.visitTypeProof,
      'mentionText': instance.mentionText,
      'contactAddress': instance.contactAddress,
      'comments': instance.comments,
      'deathCertificate': instance.deathCertificate,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'time': instance.time,
      'vehicleIsWith': instance.vehicleIsWith,
      'enableSRVisit': instance.enableSRVisit,
      'vehicleSeen': instance.vehicleSeen,
      'firSeen': instance.firSeen,
      'insuranceClaimSeen': instance.insuranceClaimSeen,
      'dispositionDocuments': instance.dispositionDocuments,
    };

DispositionDocuments _$DispositionDocumentsFromJson(
        Map<String, dynamic> json) =>
    DispositionDocuments(
      json['documentType'] as String? ?? '',
      (json['documents'] as List<dynamic>?)
              ?.map((e) => Documents.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$DispositionDocumentsToJson(
        DispositionDocuments instance) =>
    <String, dynamic>{
      'documentType': instance.documentType,
      'documents': instance.documents,
    };

Documents _$DocumentsFromJson(Map<String, dynamic> json) => Documents(
      json['name'] as String? ?? '',
      json['createdDate'] as String? ?? '',
      (json['content'] as List<dynamic>?)?.map((e) => e as int).toList() ?? [],
    );

Map<String, dynamic> _$DocumentsToJson(Documents instance) => <String, dynamic>{
      'name': instance.name,
      'createdDate': instance.createdDate,
      'content': instance.content,
    };
