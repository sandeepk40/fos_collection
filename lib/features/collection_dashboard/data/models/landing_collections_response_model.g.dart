// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'landing_collections_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LandingCollectionsResponseModel _$LandingCollectionsResponseModelFromJson(
        Map<String, dynamic> json) =>
    LandingCollectionsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : LandingCollectionsResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LandingCollectionsResponseModelToJson(
        LandingCollectionsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

LandingCollectionsResponseData _$LandingCollectionsResponseDataFromJson(
        Map<String, dynamic> json) =>
    LandingCollectionsResponseData(
      userData: json['user'] == null
          ? null
          : LandingCollectionsUserData.fromJson(
              json['user'] as Map<String, dynamic>),
      directReportsData: (json['directReports'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      rolesData:
          (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              [],
    );

Map<String, dynamic> _$LandingCollectionsResponseDataToJson(
        LandingCollectionsResponseData instance) =>
    <String, dynamic>{
      'user': instance.userData,
      'directReports': instance.directReportsData,
      'roles': instance.rolesData,
    };

LandingCollectionsUserData _$LandingCollectionsUserDataFromJson(
        Map<String, dynamic> json) =>
    LandingCollectionsUserData(
      empCode: json['empCode'] as String? ?? '',
      name: json['name'] as String? ?? '',
      designationCode: json['designationCode'] as String? ?? '',
      branchCode: json['branchCode'] as String? ?? '',
      mailId: json['mailId'] as String? ?? '',
      mobileNo: json['mobileNo'] as String? ?? '',
      reportingTo: json['reportingTo'] as String? ?? '',
      verticalCode: json['verticalCode'] as String? ?? '',
    );

Map<String, dynamic> _$LandingCollectionsUserDataToJson(
        LandingCollectionsUserData instance) =>
    <String, dynamic>{
      'empCode': instance.empCode,
      'name': instance.name,
      'designationCode': instance.designationCode,
      'branchCode': instance.branchCode,
      'mailId': instance.mailId,
      'mobileNo': instance.mobileNo,
      'reportingTo': instance.reportingTo,
      'verticalCode': instance.verticalCode,
    };
