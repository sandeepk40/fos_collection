// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerformanceDetailsResponseModel _$PerformanceDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    PerformanceDetailsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : PerformanceData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PerformanceDetailsResponseModelToJson(
        PerformanceDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PerformanceData _$PerformanceDataFromJson(Map<String, dynamic> json) =>
    PerformanceData(
      reporteesPerformanceList:
          (json['reporteePerformanceData'] as List<dynamic>?)
                  ?.map((e) => e as Map<String, dynamic>)
                  .toList() ??
              [],
      totalContactCount: json['totalContactCount'] as int? ?? 0,
    );

Map<String, dynamic> _$PerformanceDataToJson(PerformanceData instance) =>
    <String, dynamic>{
      'reporteePerformanceData': instance.reporteesPerformanceList,
      'totalContactCount': instance.totalContactCount,
    };
