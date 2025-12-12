// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'non_customer_visit_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NonCustomerVisitResponseModel _$NonCustomerVisitResponseModelFromJson(
        Map<String, dynamic> json) =>
    NonCustomerVisitResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : NonCustomerVisitData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NonCustomerVisitResponseModelToJson(
        NonCustomerVisitResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      if (instance.data case final value?) 'data': value,
      if (instance.errorCode case final value?) 'errorCode': value,
      if (instance.errorResponse case final value?) 'errorMessages': value,
    };

NonCustomerVisitData _$NonCustomerVisitDataFromJson(
        Map<String, dynamic> json) =>
    NonCustomerVisitData(
      message: json['message'] as String,
    );

Map<String, dynamic> _$NonCustomerVisitDataToJson(
        NonCustomerVisitData instance) =>
    <String, dynamic>{
      'message': instance.message,
    };
