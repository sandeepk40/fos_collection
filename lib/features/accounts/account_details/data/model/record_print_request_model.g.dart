// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_print_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPrintRequestModel _$RecordPrintRequestModelFromJson(
        Map<String, dynamic> json) =>
    RecordPrintRequestModel(
      hpaNo: json['hpaNo'] as String,
      receiptNo: json['receiptNo'] as String,
      amount: json['amount'] as String,
      mode: json['mode'] as String,
      mobileNumber: json['mobileNumber'] as String,
    );

Map<String, dynamic> _$RecordPrintRequestModelToJson(
        RecordPrintRequestModel instance) =>
    <String, dynamic>{
      'hpaNo': instance.hpaNo,
      'receiptNo': instance.receiptNo,
      'amount': instance.amount,
      'mode': instance.mode,
      'mobileNumber': instance.mobileNumber,
    };
