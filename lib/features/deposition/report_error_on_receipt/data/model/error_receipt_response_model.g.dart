// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_receipt_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorReceiptResponseModel _$ErrorReceiptResponseModelFromJson(
        Map<String, dynamic> json) =>
    ErrorReceiptResponseModel(
      status: json['status'] as String? ?? '',
      errorReceiptData: json['data'] == null
          ? null
          : ErrorReceiptData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ErrorReceiptResponseModelToJson(
        ErrorReceiptResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.errorReceiptData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ErrorReceiptData _$ErrorReceiptDataFromJson(Map<String, dynamic> json) =>
    ErrorReceiptData(
      receiptNo: json['receiptNo'] as String? ?? '',
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble() ?? 0.0,
      receiptDate: json['receiptDate'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      paymentMode: json['paymentMode'] as String? ?? '',
      hpaNo: json['hpaNo'] as String? ?? '',
    );

Map<String, dynamic> _$ErrorReceiptDataToJson(ErrorReceiptData instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'receiptAmount': instance.receiptAmount,
      'receiptDate': instance.receiptDate,
      'customerName': instance.customerName,
      'accountType': instance.accountType,
      'branch': instance.branch,
      'paymentMode': instance.paymentMode,
      'hpaNo': instance.hpaNo,
    };
