// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lat_long_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LatLongResponseModel _$LatLongResponseModelFromJson(
        Map<String, dynamic> json) =>
    LatLongResponseModel(
      status: json['status'] as String? ?? '',
      resultData: json['data'] == null
          ? null
          : ResultData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LatLongResponseModelToJson(
        LatLongResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.resultData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ResultData _$ResultDataFromJson(Map<String, dynamic> json) => ResultData(
      results: (json['results'] as List<dynamic>?)
              ?.map((e) => GeometryData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$ResultDataToJson(ResultData instance) =>
    <String, dynamic>{
      'results': instance.results,
    };

GeometryData _$GeometryDataFromJson(Map<String, dynamic> json) => GeometryData(
      geometry: json['geometry'] == null
          ? null
          : Geometry.fromJson(json['geometry'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GeometryDataToJson(GeometryData instance) =>
    <String, dynamic>{
      'geometry': instance.geometry,
    };

Geometry _$GeometryFromJson(Map<String, dynamic> json) => Geometry(
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GeometryToJson(Geometry instance) => <String, dynamic>{
      'location': instance.location,
    };

LocationData _$LocationDataFromJson(Map<String, dynamic> json) => LocationData(
      lat: (json['lat'] as num?)?.toDouble() ?? 0.0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$LocationDataToJson(LocationData instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };
