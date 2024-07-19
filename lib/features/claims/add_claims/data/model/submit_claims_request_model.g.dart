// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_claims_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitClaimsRequest _$SubmitClaimsRequestFromJson(Map<String, dynamic> json) =>
    SubmitClaimsRequest(
      modeOfTravel: json['modeOfTravel'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      longitude: json['longitude'] as String? ?? '',
      visitPurpose: json['visitPurpose'] as String? ?? '',
      applicationId: json['applicationId'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      purpose: json['purpose'] as String? ?? '',
      subPurpose: json['subPurpose'] as String? ?? '',
    )
      ..purposeCode = json['purposeCode'] as String? ?? '0'
      ..subPurposeCode = json['subPurposeCode'] as String? ?? '0';

Map<String, dynamic> _$SubmitClaimsRequestToJson(
        SubmitClaimsRequest instance) =>
    <String, dynamic>{
      'modeOfTravel': instance.modeOfTravel,
      'visitPurpose': instance.visitPurpose,
      'applicationId': instance.applicationId,
      'customerName': instance.customerName,
      'purposeCode': instance.purposeCode,
      'subPurposeCode': instance.subPurposeCode,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'purpose': instance.purpose,
      'subPurpose': instance.subPurpose,
    };
