// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_error_api_details_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendErrorApiDetailsResp _$SendErrorApiDetailsRespFromJson(
        Map<String, dynamic> json) =>
    SendErrorApiDetailsResp(
      status: json['status'] as String? ?? '',
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendErrorApiDetailsRespToJson(
        SendErrorApiDetailsResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
