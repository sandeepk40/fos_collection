// GENERATED CODE - DO NOT MODIFY BY HAND

part of 're_generate_otp_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegenerateOtpRequestModel _$RegenerateOtpRequestModelFromJson(
        Map<String, dynamic> json) =>
    RegenerateOtpRequestModel(
      ipaddress: json['ipaddress'] as String,
      email: json['email'] as String?,
      mobile: json['mobile'] as String,
    );

Map<String, dynamic> _$RegenerateOtpRequestModelToJson(
        RegenerateOtpRequestModel instance) =>
    <String, dynamic>{
      'ipaddress': instance.ipaddress,
      'email': instance.email,
      'mobile': instance.mobile,
    };
