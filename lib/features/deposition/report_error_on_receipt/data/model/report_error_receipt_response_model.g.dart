// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_error_receipt_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportErrReceiptResponseModel _$ReportErrReceiptResponseModelFromJson(
        Map<String, dynamic> json) =>
    ReportErrReceiptResponseModel(
      status: json['status'] as String? ?? '',
      receiptData: (json['data'] as List<dynamic>?)
          ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReportErrReceiptResponseModelToJson(
        ReportErrReceiptResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.receiptData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ReceiptData _$ReceiptDataFromJson(Map<String, dynamic> json) => ReceiptData(
      receiptNo: json['receiptNo'] as String,
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble() ?? 0.0,
      customerName: json['customerName'] as String? ?? '',
      paymentMode: json['paymentMode'] as String? ?? '',
      hpaNo: json['hpaNo'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      receiptDate: json['receiptDate'] as String? ?? '',
      errorReportedDate: json['errorReportedDate'] as String? ?? '',
      hasError: json['hasError'] as bool? ?? false,
    );

Map<String, dynamic> _$ReceiptDataToJson(ReceiptData instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'receiptAmount': instance.receiptAmount,
      'receiptDate': instance.receiptDate,
      'customerName': instance.customerName,
      'accountType': instance.accountType,
      'branch': instance.branch,
      'paymentMode': instance.paymentMode,
      'errorReportedDate': instance.errorReportedDate,
      'hasError': instance.hasError,
      'hpaNo': instance.hpaNo,
    };
