// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hpa_number_search_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HpaNumberSearchResponseModel _$HpaNumberSearchResponseModelFromJson(
        Map<String, dynamic> json) =>
    HpaNumberSearchResponseModel(
      status: json['status'] as String,
      accountDetails:
          AccountDetails.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HpaNumberSearchResponseModelToJson(
        HpaNumberSearchResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.accountDetails,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AccountDetails _$AccountDetailsFromJson(Map<String, dynamic> json) =>
    AccountDetails(
      loanAccountNumber: json['loanAccountNumber'] as String?,
      overDueAmount: json['overDueAmount'] as String?,
      contactAddress: (json['contactAddress'] as List<dynamic>?)
          ?.map((e) => AddressDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      contactNumber: (json['contactNumber'] as List<dynamic>?)
          ?.map((e) => ContactDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..legalInitiated = json['legalInitiated'] as String?;

Map<String, dynamic> _$AccountDetailsToJson(AccountDetails instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'overDueAmount': instance.overDueAmount,
      'legalInitiated': instance.legalInitiated,
      'contactAddress': instance.contactAddress,
      'contactNumber': instance.contactNumber,
    };

ContactDetails _$ContactDetailsFromJson(Map<String, dynamic> json) =>
    ContactDetails(
      phoneNumber: json['phoneNumber'] as String? ?? "",
      type: json['type'] as String? ?? "",
    );

Map<String, dynamic> _$ContactDetailsToJson(ContactDetails instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'type': instance.type,
    };

AddressDetails _$AddressDetailsFromJson(Map<String, dynamic> json) =>
    AddressDetails(
      addressLine1: json['addressLine1'] as String? ?? "",
      addressLine2: json['addressLine2'] as String? ?? "",
      city: json['city'] as String? ?? "",
      state: json['state'] as String? ?? "",
      type: json['type'] as String? ?? "",
    );

Map<String, dynamic> _$AddressDetailsToJson(AddressDetails instance) =>
    <String, dynamic>{
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'city': instance.city,
      'state': instance.state,
      'type': instance.type,
    };
