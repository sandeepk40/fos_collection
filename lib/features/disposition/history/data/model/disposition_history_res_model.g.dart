// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disposition_history_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DispositionHistoryRespModel _$DispositionHistoryRespModelFromJson(
        Map<String, dynamic> json) =>
    DispositionHistoryRespModel(
      status: json['status'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) =>
                  DispositionHistoryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DispositionHistoryRespModelToJson(
        DispositionHistoryRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

DispositionHistoryModel _$DispositionHistoryModelFromJson(
        Map<String, dynamic> json) =>
    DispositionHistoryModel(
      referenceNumber: json['referenceNumber'] as String? ?? '',
      modeOfContact: json['modeOfContact'] as String? ?? '',
      disposition: json['disposition'] as String? ?? '',
      subDisposition: json['subDisposition'] as String? ?? '',
      creationDate: json['creationDate'] as String? ?? '',
      actionCode: json['actionCode'] as String? ?? '',
    );

Map<String, dynamic> _$DispositionHistoryModelToJson(
        DispositionHistoryModel instance) =>
    <String, dynamic>{
      'referenceNumber': instance.referenceNumber,
      'modeOfContact': instance.modeOfContact,
      'creationDate': instance.creationDate,
      'disposition': instance.disposition,
      'subDisposition': instance.subDisposition,
      'actionCode': instance.actionCode,
    };
