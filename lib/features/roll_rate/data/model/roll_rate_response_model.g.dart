// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roll_rate_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RollRateResponseModel _$RollRateResponseModelFromJson(
        Map<String, dynamic> json) =>
    RollRateResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : RollRateDataModel.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RollRateResponseModelToJson(
        RollRateResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

RollRateDataModel _$RollRateDataModelFromJson(Map<String, dynamic> json) =>
    RollRateDataModel(
      rollRateData: (json['contracts'] as List<dynamic>?)
              ?.map((e) => RollRateData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$RollRateDataModelToJson(RollRateDataModel instance) =>
    <String, dynamic>{
      'contracts': instance.rollRateData,
    };

RollRateData _$RollRateDataFromJson(Map<String, dynamic> json) => RollRateData(
      parameter: json['parameter'] as String? ?? '',
      noOfContracts: json['noOfContracts'] as num? ?? 0.0,
      ageing: json['ageing'] as String? ?? '',
      percentage: json['percentage'] as String? ?? '',
    );

Map<String, dynamic> _$RollRateDataToJson(RollRateData instance) =>
    <String, dynamic>{
      'parameter': instance.parameter,
      'noOfContracts': instance.noOfContracts,
      'ageing': instance.ageing,
      'percentage': instance.percentage,
    };
