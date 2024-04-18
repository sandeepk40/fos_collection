// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'linked_loan_executive_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LinkedLoanExecutiveResponseModel _$LinkedLoanExecutiveResponseModelFromJson(
        Map<String, dynamic> json) =>
    LinkedLoanExecutiveResponseModel(
      status: json['status'] as String? ?? '',
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    )..data = (json['data'] as List<dynamic>?)
            ?.map((e) =>
                LinkedLoanExecutiveData.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];

Map<String, dynamic> _$LinkedLoanExecutiveResponseModelToJson(
        LinkedLoanExecutiveResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
      'data': instance.data,
    };

LinkedLoanExecutiveData _$LinkedLoanExecutiveDataFromJson(
        Map<String, dynamic> json) =>
    LinkedLoanExecutiveData(
      executiveName: json['executiveName'] as String? ?? '',
      executiveContactNumber: json['executiveContactNumber'] as String? ?? '',
      executiveSapCode: json['executiveSapCode'] as String? ?? '',
    );

Map<String, dynamic> _$LinkedLoanExecutiveDataToJson(
        LinkedLoanExecutiveData instance) =>
    <String, dynamic>{
      'executiveName': instance.executiveName,
      'executiveContactNumber': instance.executiveContactNumber,
      'executiveSapCode': instance.executiveSapCode,
    };
