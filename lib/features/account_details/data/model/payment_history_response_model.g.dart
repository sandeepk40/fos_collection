// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_history_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentHistoryResponseModel _$PaymentHistoryResponseModelFromJson(
        Map<String, dynamic> json) =>
    PaymentHistoryResponseModel(
      status: json['status'] as String? ?? '',
      paymentHistoryData: json['data'] == null
          ? null
          : PaymentHistoryData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PaymentHistoryResponseModelToJson(
        PaymentHistoryResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.paymentHistoryData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PaymentHistoryData _$PaymentHistoryDataFromJson(Map<String, dynamic> json) =>
    PaymentHistoryData(
      paymentHistory: (json['paymenthistory'] as List<dynamic>?)
              ?.map((e) => PaymentsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      currentNACHMandateStatus:
          json['currentNACHMandateStatus'] as String? ?? '',
    );

Map<String, dynamic> _$PaymentHistoryDataToJson(PaymentHistoryData instance) =>
    <String, dynamic>{
      'paymenthistory': instance.paymentHistory,
      'currentNACHMandateStatus': instance.currentNACHMandateStatus,
    };

PaymentsData _$PaymentsDataFromJson(Map<String, dynamic> json) => PaymentsData(
      receiptNo: json['receiptNo'] as int? ?? 0,
      paymentMode: json['paymentMode'] as String? ?? '',
      mobileNo: json['mobileNo'] as int? ?? 0,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentDate: json['paymentDate'] as String? ?? '',
    );

Map<String, dynamic> _$PaymentsDataToJson(PaymentsData instance) =>
    <String, dynamic>{
      'receiptNo': instance.receiptNo,
      'amount': instance.amount,
      'paymentDate': instance.paymentDate,
      'paymentMode': instance.paymentMode,
      'mobileNo': instance.mobileNo,
    };
