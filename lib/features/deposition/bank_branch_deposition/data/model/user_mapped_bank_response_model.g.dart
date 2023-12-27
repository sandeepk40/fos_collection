// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_mapped_bank_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserMappedBankResponseModel _$UserMappedBankResponseModelFromJson(
        Map<String, dynamic> json) =>
    UserMappedBankResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : UserMappedBankData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserMappedBankResponseModelToJson(
        UserMappedBankResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

UserMappedBankData _$UserMappedBankDataFromJson(Map<String, dynamic> json) =>
    UserMappedBankData(
      mappedBankDetails: (json['bankDetails'] as List<dynamic>?)
          ?.map((e) => MappedBankDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserMappedBankDataToJson(UserMappedBankData instance) =>
    <String, dynamic>{
      'bankDetails': instance.mappedBankDetails,
    };

MappedBankDetail _$MappedBankDetailFromJson(Map<String, dynamic> json) =>
    MappedBankDetail(
      branchName: json['branchName'] as String? ?? '',
      branchKey: json['branchKey'] as int? ?? 0,
      tcCode: json['tcCode'] as String? ?? '',
    );

Map<String, dynamic> _$MappedBankDetailToJson(MappedBankDetail instance) =>
    <String, dynamic>{
      'branchName': instance.branchName,
      'branchKey': instance.branchKey,
      'tcCode': instance.tcCode,
    };
