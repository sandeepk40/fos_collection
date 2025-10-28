// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sme_allocated_account_resp_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SmeAllocatedAccountRespModel _$SmeAllocatedAccountRespModelFromJson(
        Map<String, dynamic> json) =>
    SmeAllocatedAccountRespModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : SmeAllocatedAccountDataResp.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SmeAllocatedAccountRespModelToJson(
        SmeAllocatedAccountRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

SmeAllocatedAccountDataResp _$SmeAllocatedAccountDataRespFromJson(
        Map<String, dynamic> json) =>
    SmeAllocatedAccountDataResp(
      allocatedAccounts: (json['accounts'] as List<dynamic>?)
              ?.map((e) =>
                  SmeAllocatedAccountModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SmeAllocatedAccountDataRespToJson(
        SmeAllocatedAccountDataResp instance) =>
    <String, dynamic>{
      'accounts': instance.allocatedAccounts,
      'totalCount': instance.totalCount,
    };

SmeAllocatedAccountModel _$SmeAllocatedAccountModelFromJson(
        Map<String, dynamic> json) =>
    SmeAllocatedAccountModel(
      hpa: json['hpa'] as String? ?? '',
      name: json['name'] as String? ?? '',
      overDueDemand: json['overDueDemand'] as String? ?? '0',
      currentDueDemand: json['currentDueDemand'] as String? ?? '0',
      dueDate: json['dueDate'] as String? ?? '',
      openingDpd: json['openingDpd'] as String? ?? '',
      currentDpd: json['currentDpd'] as String? ?? '',
      contactNumber: json['contactNumber'] as String? ?? '',
    );

Map<String, dynamic> _$SmeAllocatedAccountModelToJson(
        SmeAllocatedAccountModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'hpa': instance.hpa,
      'overDueDemand': instance.overDueDemand,
      'currentDueDemand': instance.currentDueDemand,
      'dueDate': instance.dueDate,
      'openingDpd': instance.openingDpd,
      'currentDpd': instance.currentDpd,
      'contactNumber': instance.contactNumber,
    };
