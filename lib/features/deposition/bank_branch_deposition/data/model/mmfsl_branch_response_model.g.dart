// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mmfsl_branch_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MMFSLBranchResponseModel _$MMFSLBranchResponseModelFromJson(
        Map<String, dynamic> json) =>
    MMFSLBranchResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : MMFSLBranchesResponseModel.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MMFSLBranchResponseModelToJson(
        MMFSLBranchResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

MMFSLBranchesResponseModel _$MMFSLBranchesResponseModelFromJson(
        Map<String, dynamic> json) =>
    MMFSLBranchesResponseModel(
      branches: (json['branches'] as List<dynamic>?)
          ?.map((e) => MMFSLBranch.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MMFSLBranchesResponseModelToJson(
        MMFSLBranchesResponseModel instance) =>
    <String, dynamic>{
      'branches': instance.branches,
    };

MMFSLBranch _$MMFSLBranchFromJson(Map<String, dynamic> json) => MMFSLBranch(
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$MMFSLBranchToJson(MMFSLBranch instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
    };
