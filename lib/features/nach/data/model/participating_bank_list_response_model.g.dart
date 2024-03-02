// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participating_bank_list_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParticipatingBankListResponseModel _$ParticipatingBankListResponseModelFromJson(
        Map<String, dynamic> json) =>
    ParticipatingBankListResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : ParticipatingBankListDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ParticipatingBankListResponseModelToJson(
        ParticipatingBankListResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ParticipatingBankListDataModel _$ParticipatingBankListDataModelFromJson(
        Map<String, dynamic> json) =>
    ParticipatingBankListDataModel(
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$ParticipatingBankListDataModelToJson(
        ParticipatingBankListDataModel instance) =>
    <String, dynamic>{
      'message': instance.message,
    };
