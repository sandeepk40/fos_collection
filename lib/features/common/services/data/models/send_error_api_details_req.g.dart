// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_error_api_details_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendErrorApiDetailsReq _$SendErrorApiDetailsReqFromJson(
        Map<String, dynamic> json) =>
    SendErrorApiDetailsReq(
      requestHeader: json['requestHeader'] as Map<String, dynamic>,
      requestBody: json['request'] as Map<String, dynamic>,
      response: json['response'] as Map<String, dynamic>,
      statusCode: json['statusCode'] as String,
      page: json['page'] as String,
      url: json['url'] as String,
      comments: json['comments'] as String,
    );

Map<String, dynamic> _$SendErrorApiDetailsReqToJson(
        SendErrorApiDetailsReq instance) =>
    <String, dynamic>{
      'requestHeader': instance.requestHeader,
      'request': instance.requestBody,
      'response': instance.response,
      'statusCode': instance.statusCode,
      'page': instance.page,
      'url': instance.url,
      'comments': instance.comments,
    };
