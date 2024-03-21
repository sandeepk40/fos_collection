// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_receipt_status_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateReceiptStatusRequestModel _$UpdateReceiptStatusRequestModelFromJson(
        Map<String, dynamic> json) =>
    UpdateReceiptStatusRequestModel(
      receiptIds: (json['receiptIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$UpdateReceiptStatusRequestModelToJson(
        UpdateReceiptStatusRequestModel instance) =>
    <String, dynamic>{
      'receiptIds': instance.receiptIds,
    };
