// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_location_history_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleLocationHistoryResponseModel
    _$VehicleLocationHistoryResponseModelFromJson(Map<String, dynamic> json) =>
        VehicleLocationHistoryResponseModel(
          status: json['status'] as String,
          data: (json['data'] as List<dynamic>)
              .map((e) =>
                  VehicleLocationDetails.fromJson(e as Map<String, dynamic>))
              .toList(),
        )
          ..errorCode = json['errorCode'] as String? ?? ''
          ..errorResponse = json['errorResponse'] == null
              ? null
              : ErrorResponse.fromJson(
                  json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$VehicleLocationHistoryResponseModelToJson(
        VehicleLocationHistoryResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

VehicleLocationDetails _$VehicleLocationDetailsFromJson(
        Map<String, dynamic> json) =>
    VehicleLocationDetails(
      latitude: json['latitude'] as String,
      longitude: json['longitude'] as String,
      createdDt: DateTime.parse(json['createdDt'] as String),
    );

Map<String, dynamic> _$VehicleLocationDetailsToJson(
        VehicleLocationDetails instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'createdDt': instance.createdDt.toIso8601String(),
    };
