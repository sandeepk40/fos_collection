// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_upload_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaUploadResponseModel _$MediaUploadResponseModelFromJson(
        Map<String, dynamic> json) =>
    MediaUploadResponseModel(
      status: json['status'] as String? ?? '',
      mediaUploadResponseData: json['data'] == null
          ? null
          : MediaUploadResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
    )
      ..errorCode = json['errorCode'] as String? ?? ''
      ..errorResponse = json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$MediaUploadResponseModelToJson(
        MediaUploadResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.mediaUploadResponseData?.toJson(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

MediaUploadResponseData _$MediaUploadResponseDataFromJson(
        Map<String, dynamic> json) =>
    MediaUploadResponseData(
      extension: json['extension'] as String? ?? '',
      name: json['name'] as String? ?? '',
      size: json['size'] as String? ?? '',
      content: json['content'] as String? ?? '',
      s3Key: json['s3Key'] as String? ?? '',
    );

Map<String, dynamic> _$MediaUploadResponseDataToJson(
        MediaUploadResponseData instance) =>
    <String, dynamic>{
      'extension': instance.extension,
      'name': instance.name,
      'size': instance.size,
      'content': instance.content,
      's3Key': instance.s3Key,
    };
