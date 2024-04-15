// GENERATED CODE - DO NOT MODIFY BY HAND

part of 're_generate_otp_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReGenerateOtpRequestModel _$ReGenerateOtpRequestModelFromJson(
        Map<String, dynamic> json) =>
    ReGenerateOtpRequestModel(
      ipaddress: json['ipaddress'] as String,
      email: json['email'] as String?,
      mobile: json['mobile'] as String,
    );

Map<String, dynamic> _$ReGenerateOtpRequestModelToJson(
        ReGenerateOtpRequestModel instance) =>
    <String, dynamic>{
      'ipaddress': instance.ipaddress,
      'email': instance.email,
      'mobile': instance.mobile,
    };
