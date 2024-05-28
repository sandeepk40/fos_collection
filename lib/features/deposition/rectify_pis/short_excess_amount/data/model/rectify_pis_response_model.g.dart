// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rectify_pis_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RectifyPisResponseModel _$RectifyPisResponseModelFromJson(
        Map<String, dynamic> json) =>
    RectifyPisResponseModel(
      status: json['status'] as String? ?? '',
      rectifyPisData: json['data'] == null
          ? null
          : RectifyPisData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RectifyPisResponseModelToJson(
        RectifyPisResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.rectifyPisData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

RectifyPisData _$RectifyPisDataFromJson(Map<String, dynamic> json) =>
    RectifyPisData(
      unbatchedPayments: json['unBatchedPayments'] == null
          ? null
          : UnbatchedDepositionData.fromJson(
              json['unBatchedPayments'] as Map<String, dynamic>),
      pisDetails: (json['pisDetails'] as List<dynamic>?)
          ?.map((e) => PISData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RectifyPisDataToJson(RectifyPisData instance) =>
    <String, dynamic>{
      'unBatchedPayments': instance.unbatchedPayments,
      'pisDetails': instance.pisDetails,
    };
