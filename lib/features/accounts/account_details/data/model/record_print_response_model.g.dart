// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_print_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPrintResponseModel _$RecordPrintResponseModelFromJson(
        Map<String, dynamic> json) =>
    RecordPrintResponseModel(
      status: json['status'] as String? ?? '',
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecordPrintResponseModelToJson(
        RecordPrintResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
