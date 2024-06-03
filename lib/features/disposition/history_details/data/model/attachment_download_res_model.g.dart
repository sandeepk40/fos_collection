// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_download_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttachmentDownloadRespModel _$AttachmentDownloadRespModelFromJson(
        Map<String, dynamic> json) =>
    AttachmentDownloadRespModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : AttachmentDataModel.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AttachmentDownloadRespModelToJson(
        AttachmentDownloadRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AttachmentDataModel _$AttachmentDataModelFromJson(Map<String, dynamic> json) =>
    AttachmentDataModel(
      extension: json['extension'] as String? ?? '',
      name: json['name'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );

Map<String, dynamic> _$AttachmentDataModelToJson(
        AttachmentDataModel instance) =>
    <String, dynamic>{
      'extension': instance.extension,
      'name': instance.name,
      'content': instance.content,
    };
