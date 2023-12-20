// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soa_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SOAResponseModel _$SOAResponseModelFromJson(Map<String, dynamic> json) =>
    SOAResponseModel(
      status: json['status'] as String? ?? '',
      hpaNo: json['contractNo'] as String?,
      empCode: json['empcode'] as String?,
      image: json['imageurl'] as String,
      fromDate: json['fromDate'] as String?,
      dateOfGeneration: json['dateOfGen'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SOAResponseModelToJson(SOAResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'contractNo': instance.hpaNo,
      'fromDate': instance.fromDate,
      'empcode': instance.empCode,
      'dateOfGen': instance.dateOfGeneration,
      'imageurl': instance.image,
      'errorResponse': instance.errorResponse,
    };
