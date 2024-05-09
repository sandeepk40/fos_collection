// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fe_tracking_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FETrackingResponseModel _$FETrackingResponseModelFromJson(
        Map<String, dynamic> json) =>
    FETrackingResponseModel(
      status: json['status'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FETrackingDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FETrackingResponseModelToJson(
        FETrackingResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

FETrackingDataModel _$FETrackingDataModelFromJson(Map<String, dynamic> json) =>
    FETrackingDataModel(
      empCode: json['empCode'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      longitude: json['longitude'] as String? ?? '',
      updatedDate:
          const DateTimeConverter().fromJson(json['updatedDt'] as String?),
      name: json['name'] as String? ?? '',
      mobileNo: json['mobileNo'] as String? ?? '',
    );

Map<String, dynamic> _$FETrackingDataModelToJson(
        FETrackingDataModel instance) =>
    <String, dynamic>{
      'empCode': instance.empCode,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'updatedDt': const DateTimeConverter().toJson(instance.updatedDate),
      'name': instance.name,
      'mobileNo': instance.mobileNo,
    };
