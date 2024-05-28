// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposition_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepositionResponseModel _$DepositionResponseModelFromJson(
        Map<String, dynamic> json) =>
    DepositionResponseModel(
      status: json['status'] as String? ?? '',
      depositionData: json['data'] == null
          ? null
          : DepositionData.fromJson(json['data'] as Map<String, dynamic>),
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
      'data': instance.depositionData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

DepositionData _$DepositionDataFromJson(Map<String, dynamic> json) =>
    DepositionData(
      unbatchedPayments: json['unbatchedPayments'] == null
          ? null
          : UnbatchedDepositionData.fromJson(
              json['unbatchedPayments'] as Map<String, dynamic>),
      rejectedPis: json['rejectedPis'] == null
          ? null
          : PISData.fromJson(json['rejectedPis'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DepositionDataToJson(DepositionData instance) =>
    <String, dynamic>{
      'unbatchedPayments': instance.unbatchedPayments,
      'rejectedPis': instance.rejectedPis,
    };

UnbatchedDepositionData _$UnbatchedDepositionDataFromJson(
        Map<String, dynamic> json) =>
    UnbatchedDepositionData(
      cashOnlineList: (json['cashOnline'] as List<dynamic>?)
              ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      cashOfflineList: (json['cashOffline'] as List<dynamic>?)
              ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalOfflineCashAmount:
          (json['totalOfflineCashAmount'] as num?)?.toDouble() ?? 0.0,
      totalOfflineCashReceipts: json['totalOfflineCashReceipts'] as int? ?? 0,
      totalOnlineCashAmount:
          (json['totalOnlineCashAmount'] as num?)?.toDouble() ?? 0.0,
      totalOnlineCashReceipts: json['totalOnlineCashReceipts'] as int? ?? 0,
      chequeList: (json['cheque'] as List<dynamic>?)
              ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalChequeAmount: (json['totalChequeAmount'] as num?)?.toDouble() ?? 0.0,
      totalChequeReceipts: json['totalChequeReceipts'] as int? ?? 0,
      dDList: (json['dd'] as List<dynamic>?)
              ?.map((e) => ReceiptData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalDDAmount: (json['totalDDAmount'] as num?)?.toDouble() ?? 0.0,
      totalDDReceipts: json['totalDDReceipts'] as int? ?? 0,
    );

Map<String, dynamic> _$UnbatchedDepositionDataToJson(
        UnbatchedDepositionData instance) =>
    <String, dynamic>{
      'cashOnline': instance.cashOnlineList,
      'totalOnlineCashAmount': instance.totalOnlineCashAmount,
      'totalOnlineCashReceipts': instance.totalOnlineCashReceipts,
      'cashOffline': instance.cashOfflineList,
      'totalOfflineCashAmount': instance.totalOfflineCashAmount,
      'totalOfflineCashReceipts': instance.totalOfflineCashReceipts,
      'cheque': instance.chequeList,
      'totalChequeAmount': instance.totalChequeAmount,
      'totalChequeReceipts': instance.totalChequeReceipts,
      'dd': instance.dDList,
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
