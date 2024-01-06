// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'undeposited_payments_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnDepositedPaymentsResponseModel _$UnDepositedPaymentsResponseModelFromJson(
        Map<String, dynamic> json) =>
    UnDepositedPaymentsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : UnDepositedPaymentsResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UnDepositedPaymentsResponseModelToJson(
        UnDepositedPaymentsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data?.toJson(),
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse?.toJson(),
    };

UnDepositedPaymentsResponseData _$UnDepositedPaymentsResponseDataFromJson(
        Map<String, dynamic> json) =>
    UnDepositedPaymentsResponseData(
      unDepositedPaymentsList: (json['undepositedpayments'] as List<dynamic>?)
              ?.map(
                  (e) => UnDepositedPayment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$UnDepositedPaymentsResponseDataToJson(
        UnDepositedPaymentsResponseData instance) =>
    <String, dynamic>{
      'undepositedpayments': instance.unDepositedPaymentsList,
    };

UnDepositedPayment _$UnDepositedPaymentFromJson(Map<String, dynamic> json) =>
    UnDepositedPayment(
      hpaNo: json['hpaNo'] as String? ?? '',
      receiptNo: json['receiptNo'] as String? ?? '',
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0,
      receiptAmount: (json['receiptAmount'] as num?)?.toDouble() ?? 0,
      paymentMode: json['paymentMode'] as String? ?? '',
      batchStatus: json['batchStatus'] as String? ?? '',
      handOverStatus: json['handOverStatus'] as String? ?? '',
      receiptDate: json['receiptDate'] as String? ?? '',
    );

Map<String, dynamic> _$UnDepositedPaymentToJson(UnDepositedPayment instance) =>
    <String, dynamic>{
      'hpaNo': instance.hpaNo,
      'receiptNo': instance.receiptNo,
      'totalAmount': instance.totalAmount,
      'receiptAmount': instance.receiptAmount,
      'paymentMode': instance.paymentMode,
      'batchStatus': instance.batchStatus,
      'handOverStatus': instance.handOverStatus,
      'receiptDate': instance.receiptDate,
    };
