// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_error_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportErrRequestModel _$ReportErrRequestModelFromJson(
        Map<String, dynamic> json) =>
    ReportErrRequestModel(
      receiptNo:
          (json['receiptNo'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ReportErrRequestModelToJson(
        ReportErrRequestModel instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
    };
