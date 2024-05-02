// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generate_otp_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GenerateOtpRequestModel _$GenerateOtpRequestModelFromJson(
        Map<String, dynamic> json) =>
    GenerateOtpRequestModel(
      ipaddress: json['ipaddress'] as String,
      email: json['email'] as String?,
      mobile: json['mobile'] as String,
    );

Map<String, dynamic> _$GenerateOtpRequestModelToJson(
        GenerateOtpRequestModel instance) =>
    <String, dynamic>{
      'ipaddress': instance.ipaddress,
      'email': instance.email,
      'mobile': instance.mobile,
    };
