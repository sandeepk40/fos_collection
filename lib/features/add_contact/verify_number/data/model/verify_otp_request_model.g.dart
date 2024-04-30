// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyOtpRequestModel _$VerifyOtpRequestModelFromJson(
        Map<String, dynamic> json) =>
    VerifyOtpRequestModel(
      ipaddress: json['ipaddress'] as String,
      otp: json['otp'] as String,
      mobile: json['mobile'] as String,
    );

Map<String, dynamic> _$VerifyOtpRequestModelToJson(
        VerifyOtpRequestModel instance) =>
    <String, dynamic>{
      'ipaddress': instance.ipaddress,
      'otp': instance.otp,
      'mobile': instance.mobile,
    };
