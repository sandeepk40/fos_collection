// GENERATED CODE - DO NOT MODIFY BY HAND

part of 're_generate_otp_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegenerateOtpResponseModel _$RegenerateOtpResponseModelFromJson(
        Map<String, dynamic> json) =>
    RegenerateOtpResponseModel(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegenerateOtpResponseModelToJson(
        RegenerateOtpResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      success: json['success'] as String?,
      statusCode: json['statusCode'] as String?,
      message: json['message'] as String?,
      result: json['result'] == null
          ? null
          : Result.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'success': instance.success,
      'statusCode': instance.statusCode,
      'message': instance.message,
      'result': instance.result,
    };

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
      statusMessage: json['statusMessage'] as String?,
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'statusMessage': instance.statusMessage,
    };
