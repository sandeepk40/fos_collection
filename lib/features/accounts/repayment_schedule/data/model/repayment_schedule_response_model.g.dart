// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repayment_schedule_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RepaymentScheduleResponseModel _$RepaymentScheduleResponseModelFromJson(
        Map<String, dynamic> json) =>
    RepaymentScheduleResponseModel(
      status: json['status'] as String? ?? '',
      repaymentSchedule: (json['data'] as List<dynamic>?)
              ?.map(
                  (e) => RepaymentSchedule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RepaymentScheduleResponseModelToJson(
        RepaymentScheduleResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.repaymentSchedule,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

RepaymentSchedule _$RepaymentScheduleFromJson(Map<String, dynamic> json) =>
    RepaymentSchedule(
      installmentNo: json['installmentNo'] as int? ?? 0,
      installmentDate: json['installmentDate'] as String? ?? '',
      installmentAmount: (json['installmentAmount'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$RepaymentScheduleToJson(RepaymentSchedule instance) =>
    <String, dynamic>{
      'installmentNo': instance.installmentNo,
      'installmentDate': instance.installmentDate,
      'installmentAmount': instance.installmentAmount,
    };
