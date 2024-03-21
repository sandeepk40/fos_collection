// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_details_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerformanceDetailsRequestModel _$PerformanceDetailsRequestModelFromJson(
        Map<String, dynamic> json) =>
    PerformanceDetailsRequestModel(
      reportees: (json['reportees'] as List<dynamic>?)
          ?.map((e) => Reportee.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PerformanceDetailsRequestModelToJson(
        PerformanceDetailsRequestModel instance) =>
    <String, dynamic>{
      'reportees': instance.reportees?.map((e) => e.toJson()).toList(),
    };

Reportee _$ReporteeFromJson(Map<String, dynamic> json) => Reportee(
      sapCode: json['sapCode'] as String,
      userName: json['userName'] as String,
    );

Map<String, dynamic> _$ReporteeToJson(Reportee instance) => <String, dynamic>{
      'sapCode': instance.sapCode,
      'userName': instance.userName,
    };
