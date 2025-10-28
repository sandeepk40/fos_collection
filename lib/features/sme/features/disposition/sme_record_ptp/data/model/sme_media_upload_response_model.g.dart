// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sme_media_upload_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SmeMediaUploadResponseModel _$SmeMediaUploadResponseModelFromJson(
        Map<String, dynamic> json) =>
    SmeMediaUploadResponseModel(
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

Map<String, dynamic> _$SmeMediaUploadResponseModelToJson(
        SmeMediaUploadResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.mediaUploadResponseData?.toJson(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

MediaUploadResponseData _$MediaUploadResponseDataFromJson(
        Map<String, dynamic> json) =>
    MediaUploadResponseData(
      docId: json['docId'] as String? ?? '',
    );

Map<String, dynamic> _$MediaUploadResponseDataToJson(
        MediaUploadResponseData instance) =>
    <String, dynamic>{
      'docId': instance.docId,
    };
