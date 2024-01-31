// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposition_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepositionResponseModel _$DepositionResponseModelFromJson(
        Map<String, dynamic> json) =>
    DepositionResponseModel(
      status: json['status'] as String? ?? '',
      depositionListData: json['data'] == null
          ? null
          : DepositionListData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DepositionResponseModelToJson(
        DepositionResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.depositionListData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

DepositionListData _$DepositionListDataFromJson(Map<String, dynamic> json) =>
    DepositionListData(
      cashList: (json['cash'] as List<dynamic>?)
              ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalCashAmount: (json['totalCashAmount'] as num?)?.toDouble() ?? 0.0,
      totalCashReceipts: json['totalCashReceipts'] as int? ?? 0,
      chequeList: (json['cheque'] as List<dynamic>?)
              ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalChequeAmount: (json['totalChequeAmount'] as num?)?.toDouble() ?? 0.0,
      totalChequeReceipts: json['totalChequeReceipts'] as int? ?? 0,
      DDList: (json['dd'] as List<dynamic>?)
              ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalDDAmount: (json['totalDDAmount'] as num?)?.toDouble() ?? 0.0,
      totalDDReceipts: json['totalDDReceipts'] as int? ?? 0,
    );

Map<String, dynamic> _$DepositionListDataToJson(DepositionListData instance) =>
    <String, dynamic>{
      'cash': instance.cashList,
      'totalCashAmount': instance.totalCashAmount,
      'totalCashReceipts': instance.totalCashReceipts,
      'cheque': instance.chequeList,
      'totalChequeAmount': instance.totalChequeAmount,
      'totalChequeReceipts': instance.totalChequeReceipts,
      'dd': instance.DDList,
      'totalDDAmount': instance.totalDDAmount,
      'totalDDReceipts': instance.totalDDReceipts,
    };

ReceiptData _$ReceiptDataFromJson(Map<String, dynamic> json) => ReceiptData(
      receiptNo: json['receiptNo'] as String? ?? '',
      hpaNo: json['hpaNo'] as String? ?? '',
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble() ?? 0.0,
      receiptDate: json['receiptDate'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      hasError: json['hasError'] as bool? ?? false,
      errorReportedDate: json['errorReportedDate'] as String? ?? '',
    );

Map<String, dynamic> _$ReceiptDataToJson(ReceiptData instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'hpaNo': instance.hpaNo,
      'receiptAmount': instance.receiptAmount,
      'receiptDate': instance.receiptDate,
      'customerName': instance.customerName,
      'accountType': instance.accountType,
      'branch': instance.branch,
      'errorReportedDate': instance.errorReportedDate,
      'hasError': instance.hasError,
    };
