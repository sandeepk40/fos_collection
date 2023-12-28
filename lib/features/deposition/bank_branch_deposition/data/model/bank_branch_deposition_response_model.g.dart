// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_branch_deposition_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankBranchDepositionResponseModel _$BankBranchDepositionResponseModelFromJson(
        Map<String, dynamic> json) =>
    BankBranchDepositionResponseModel(
      status: json['status'] as String? ?? '',
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BankBranchDepositionResponseModelToJson(
        BankBranchDepositionResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
