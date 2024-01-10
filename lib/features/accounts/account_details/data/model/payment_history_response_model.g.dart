// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_history_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentHistoryResponseModel _$PaymentHistoryResponseModelFromJson(
        Map<String, dynamic> json) =>
    PaymentHistoryResponseModel(
      status: json['status'] as String? ?? '',
      paymentHistoryData: (json['data'] as List<dynamic>?)
          ?.map((e) => PaymentHistoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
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
      paymentHistory: (json['paymentHistory'] as List<dynamic>?)
              ?.map((e) => PaymentsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      currentNACHMandateStatus: json['natchStatus'] as bool? ?? false,
    )
      ..principalPlaceForBusiness =
          json['principalPlaceForBusiness'] as String? ?? ''
      ..branch = json['branch'] as String? ?? ''
      ..state = json['state'] as String? ?? ''
      ..gstinnumber = json['gstinnumber'] as String? ?? '';

Map<String, dynamic> _$PaymentHistoryDataToJson(PaymentHistoryData instance) =>
    <String, dynamic>{
      'paymentHistory': instance.paymentHistory,
      'natchStatus': instance.currentNACHMandateStatus,
      'principalPlaceForBusiness': instance.principalPlaceForBusiness,
      'branch': instance.branch,
      'state': instance.state,
      'gstinnumber': instance.gstinnumber,
    };

PaymentsData _$PaymentsDataFromJson(Map<String, dynamic> json) => PaymentsData(
      receiptNo: json['receiptNo'] as String? ?? '',
      paymentMode: json['mode'] as String? ?? '',
      mobileNo: json['mobileNumber'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentDate: json['date'] as String? ?? '',
    )
      ..paymentId = json['paymentId'] as int? ?? 0
      ..ifscCode = json['ifscCode'] as String? ?? '';

Map<String, dynamic> _$PaymentsDataToJson(PaymentsData instance) =>
    <String, dynamic>{
      'paymentId': instance.paymentId,
      'receiptNo': instance.receiptNo,
      'amount': instance.amount,
      'date': instance.paymentDate,
      'mode': instance.paymentMode,
      'mobileNumber': instance.mobileNo,
      'ifscCode': instance.ifscCode,
    };
