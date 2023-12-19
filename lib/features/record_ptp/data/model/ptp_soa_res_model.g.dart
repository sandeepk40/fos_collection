// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_soa_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PtpSOAResponseModel _$PtpSOAResponseModelFromJson(Map<String, dynamic> json) =>
    PtpSOAResponseModel(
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

Map<String, dynamic> _$PtpSOAResponseModelToJson(
        PtpSOAResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'contractNo': instance.hpaNo,
      'fromDate': instance.fromDate,
      'empcode': instance.empCode,
      'dateOfGen': instance.dateOfGeneration,
      'imageurl': instance.image,
      'errorResponse': instance.errorResponse,
    };
