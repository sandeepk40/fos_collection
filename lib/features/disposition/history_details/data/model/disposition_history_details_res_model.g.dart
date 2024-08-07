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
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      personContacted: json['personContacted'] as String? ?? '',
      referenceNumber: json['referenceNumber'] as String? ?? '',
      modeOfContact: json['modeOfContact'] as String? ?? '',
      creationDate: json['creationDate'] as String? ?? '',
      disposition: json['disposition'] as String? ?? '',
      subDisposition: json['subDisposition'] as String? ?? '',
      actionCode: json['actionCode'] as String? ?? '',
      ptpAmount: (json['ptpAmount'] as num?)?.toDouble() ?? 0.0,
      ptpDate: json['ptpDate'] as String? ?? '',
      followUpDate: json['followUpDate'] as String? ?? '',
      contactNumber: json['contactNumber'] as String? ?? '',
      contactAddress: json['contactAddress'] as String? ?? '',
      comments: json['comments'] as String? ?? '',
      deathCertificate: json['deathCertificate'] as String? ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      vehicleIsWith: json['vehicleIsWith'] as String? ?? '',
      time: json['time'] as String? ?? '',
      visitTypeProof: json['visitTypeProof'] as String? ?? '',
      mentionText: json['mentionText'] as String? ?? '',
      dispositionDocuments: (json['dispositionDocuments'] as List<dynamic>?)
              ?.map((e) =>
                  DispositionDocuments.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      enableSRVisit: json['enableSRVisit'] as bool? ?? false,
      firSeen: json['firSeen'] as bool? ?? false,
      insuranceClaimSeen: json['insuranceClaimSeen'] as bool? ?? false,
      vehicleSeen: json['vehicleSeen'] as bool? ?? false,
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
      json['documentVersionId'] as String? ?? '',
    );

Map<String, dynamic> _$DocumentsToJson(Documents instance) => <String, dynamic>{
      'name': instance.name,
      'createdDate': instance.createdDate,
      'documentVersionId': instance.documentVersionId,
    };
