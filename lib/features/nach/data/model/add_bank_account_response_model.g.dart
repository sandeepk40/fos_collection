// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_bank_account_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddBankAccountResponseModel _$AddBankAccountResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddBankAccountResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : AddBankAccountDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddBankAccountResponseModelToJson(
        AddBankAccountResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AddBankAccountDataModel _$AddBankAccountDataModelFromJson(
        Map<String, dynamic> json) =>
    AddBankAccountDataModel(
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$AddBankAccountDataModelToJson(
        AddBankAccountDataModel instance) =>
    <String, dynamic>{
      'message': instance.message,
    };
