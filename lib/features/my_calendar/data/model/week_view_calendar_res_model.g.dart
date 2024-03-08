// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_view_calendar_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeekViewCalendarRespModel _$WeekViewCalendarRespModelFromJson(
        Map<String, dynamic> json) =>
    WeekViewCalendarRespModel(
      status: json['status'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) =>
                  WeekViewCalendarModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WeekViewCalendarRespModelToJson(
        WeekViewCalendarRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

WeekViewCalendarModel _$WeekViewCalendarModelFromJson(
        Map<String, dynamic> json) =>
    WeekViewCalendarModel(
      date: json['date'] as String? ?? '',
      ptpCount: json['ptpCount'] as int? ?? 0,
      followupCount: json['followupCount'] as int? ?? 0,
      cycleCount: json['cycleCount'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
    );

Map<String, dynamic> _$WeekViewCalendarModelToJson(
        WeekViewCalendarModel instance) =>
    <String, dynamic>{
      'date': instance.date,
      'ptpCount': instance.ptpCount,
      'followupCount': instance.followupCount,
      'cycleCount': instance.cycleCount,
      'total': instance.total,
    };
