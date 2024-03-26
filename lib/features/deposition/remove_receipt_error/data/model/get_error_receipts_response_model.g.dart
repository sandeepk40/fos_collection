// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_error_receipts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetErrorReceiptsResponseModel _$GetErrorReceiptsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetErrorReceiptsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : ErrorReceipts.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetErrorReceiptsResponseModelToJson(
        GetErrorReceiptsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ErrorReceipts _$ErrorReceiptsFromJson(Map<String, dynamic> json) =>
    ErrorReceipts(
      cashList: (json['cash'] as List<dynamic>?)
              ?.map((e) =>
                  ErrorReceiptsDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      ddList: (json['dd'] as List<dynamic>?)
              ?.map((e) =>
                  ErrorReceiptsDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      chequeList: (json['cheque'] as List<dynamic>?)
              ?.map((e) =>
                  ErrorReceiptsDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$ErrorReceiptsToJson(ErrorReceipts instance) =>
    <String, dynamic>{
      'cash': instance.cashList,
      'dd': instance.ddList,
      'cheque': instance.chequeList,
    };

ErrorReceiptsDetail _$ErrorReceiptsDetailFromJson(Map<String, dynamic> json) =>
    ErrorReceiptsDetail(
      receiptNo: json['receiptNo'] as String? ?? '',
      paymentMode: json['paymentMode'] as String? ?? '',
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble() ?? 0.0,
      accountType: json['accountType'] as String? ?? '',
      receiptDate: json['receiptDate'] as String?,
      hpaNo: json['hpaNo'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
    );

Map<String, dynamic> _$ErrorReceiptsDetailToJson(
        ErrorReceiptsDetail instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'receiptDate': instance.receiptDate,
      'customerName': instance.customerName,
      'accountType': instance.accountType,
      'paymentMode': instance.paymentMode,
      'hpaNo': instance.hpaNo,
      'branch': instance.branch,
      'receiptAmount': instance.receiptAmount,
    };
