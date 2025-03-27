// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_account_status_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyAccountStatusResponseModel _$VerifyAccountStatusResponseModelFromJson(
        Map<String, dynamic> json) =>
    VerifyAccountStatusResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : VerifyAccountStatusDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyAccountStatusResponseModelToJson(
        VerifyAccountStatusResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

VerifyAccountStatusDataModel _$VerifyAccountStatusDataModelFromJson(
        Map<String, dynamic> json) =>
    VerifyAccountStatusDataModel(
      statusAsPerSource: json['statusAsPerSource'] as String? ?? '',
      accountNumber: json['accountNumber'] as String? ?? '',
      accountName: json['accountName'] as String? ?? '',
      score: (json['score'] as num?)?.toDouble() ?? 0.0,
      result: json['result'] as bool? ?? false,
    )..errorMessage = json['errorMessage'] as String? ?? '';

Map<String, dynamic> _$VerifyAccountStatusDataModelToJson(
        VerifyAccountStatusDataModel instance) =>
    <String, dynamic>{
      'statusAsPerSource': instance.statusAsPerSource,
      'accountNumber': instance.accountNumber,
      'accountName': instance.accountName,
      'score': instance.score,
      'result': instance.result,
      'errorMessage': instance.errorMessage,
    };
