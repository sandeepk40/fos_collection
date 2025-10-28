// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sme_payment_history_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SmePaymentHistoryResponseModel _$SmePaymentHistoryResponseModelFromJson(
        Map<String, dynamic> json) =>
    SmePaymentHistoryResponseModel(
      status: json['status'] as String? ?? '',
      paymentHistoryData:
          PaymentHistoryData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SmePaymentHistoryResponseModelToJson(
        SmePaymentHistoryResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.paymentHistoryData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PaymentHistoryData _$PaymentHistoryDataFromJson(Map<String, dynamic> json) =>
    PaymentHistoryData(
      hpaNo: json['hpaNo'] as String? ?? '',
      paymentHistory: (json['paymentHistory'] as List<dynamic>?)
              ?.map((e) => PaymentsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$PaymentHistoryDataToJson(PaymentHistoryData instance) =>
    <String, dynamic>{
      'hpaNo': instance.hpaNo,
      'paymentHistory': instance.paymentHistory,
    };

PaymentsData _$PaymentsDataFromJson(Map<String, dynamic> json) => PaymentsData(
      paymentId: (json['paymentId'] as num?)?.toInt() ?? 0,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentDate: json['date'] as String? ?? '',
      refundAmount: (json['refundAmount'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$PaymentsDataToJson(PaymentsData instance) =>
    <String, dynamic>{
      'paymentId': instance.paymentId,
      'refundAmount': instance.refundAmount,
      'amount': instance.amount,
      'date': instance.paymentDate,
    };
