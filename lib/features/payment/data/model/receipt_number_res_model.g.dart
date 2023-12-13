// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receipt_number_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReceiptNumberResponseModel _$ReceiptNumberResponseModelFromJson(
        Map<String, dynamic> json) =>
    ReceiptNumberResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : ReceiptNumberResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReceiptNumberResponseModelToJson(
        ReceiptNumberResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

ReceiptNumberResponseData _$ReceiptNumberResponseDataFromJson(
        Map<String, dynamic> json) =>
    ReceiptNumberResponseData(
      receiptNumbers: (json['receiptNumbers'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$ReceiptNumberResponseDataToJson(
        ReceiptNumberResponseData instance) =>
    <String, dynamic>{
      'receiptNumbers': instance.receiptNumbers,
    };
