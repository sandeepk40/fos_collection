// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sme_landing_page_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SmeLandingPageResponseModel _$SmeLandingPageResponseModelFromJson(
        Map<String, dynamic> json) =>
    SmeLandingPageResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : SmeDashboard.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SmeLandingPageResponseModelToJson(
        SmeLandingPageResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

SmeDashboard _$SmeDashboardFromJson(Map<String, dynamic> json) => SmeDashboard(
      customerContacted: json['customercontacted'] as String? ?? '0',
      customerVisited: json['visits'] as String? ?? '0',
      ptpCount: json['ptptaken'] as String? ?? '0',
      ptpDue: json['ptpdue'] as String? ?? '0',
      brokenPtp: json['brokenptp'] as String? ?? '0',
      overallCase: json['overallcase'] as String? ?? '0',
    );

Map<String, dynamic> _$SmeDashboardToJson(SmeDashboard instance) =>
    <String, dynamic>{
      'customercontacted': instance.customerContacted,
      'visits': instance.customerVisited,
      'ptptaken': instance.ptpCount,
      'brokenptp': instance.brokenPtp,
      'ptpdue': instance.ptpDue,
      'overallcase': instance.overallCase,
    };
