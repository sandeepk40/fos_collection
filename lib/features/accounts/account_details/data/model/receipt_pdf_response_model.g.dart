// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receipt_pdf_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReceiptPDFResponseModel _$ReceiptPDFResponseModelFromJson(
        Map<String, dynamic> json) =>
    ReceiptPDFResponseModel(
      status: json['status'] as String? ?? '',
      receiptPDFData: json['data'] == null
          ? null
          : ReceiptPDFData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReceiptPDFResponseModelToJson(
        ReceiptPDFResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.receiptPDFData,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

ReceiptPDFData _$ReceiptPDFDataFromJson(Map<String, dynamic> json) =>
    ReceiptPDFData(
      preSignedUrl: json['preSignedUrl'] as String? ?? '',
    );

Map<String, dynamic> _$ReceiptPDFDataToJson(ReceiptPDFData instance) =>
    <String, dynamic>{
      'preSignedUrl': instance.preSignedUrl,
    };
