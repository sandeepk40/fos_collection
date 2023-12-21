// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soa_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SOAResponseModel _$SOAResponseModelFromJson(Map<String, dynamic> json) =>
    SOAResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : SOAResponseDataModel.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SOAResponseModelToJson(SOAResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

SOAResponseDataModel _$SOAResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    SOAResponseDataModel(
      status: json['status'] as String? ?? '',
      contractNo: json['contractNo'] as String? ?? '',
      fromDate: json['fromDate'] as String? ?? '',
      afcRate: json['afcRate'] as String? ?? '',
      generatedFrom: json['generatedFrom'] as String? ?? '',
      empcode: json['empcode'] as String? ?? '',
      dateOfGen: json['dateOfGen'] as String? ?? '',
      browser: json['browser'] as String? ?? '',
      ipAddress: json['ipAddress'] as String? ?? '',
      imageurl: json['imageurl'] as String? ?? '',
      signature: json['signature'] as String? ?? '',
      appn_no: json['appn_no'] as String? ?? '',
    );

Map<String, dynamic> _$SOAResponseDataModelToJson(
        SOAResponseDataModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'contractNo': instance.contractNo,
      'fromDate': instance.fromDate,
      'afcRate': instance.afcRate,
      'generatedFrom': instance.generatedFrom,
      'empcode': instance.empcode,
      'dateOfGen': instance.dateOfGen,
      'browser': instance.browser,
      'ipAddress': instance.ipAddress,
      'imageurl': instance.imageurl,
      'signature': instance.signature,
      'appn_no': instance.appn_no,
    };
