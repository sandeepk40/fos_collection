// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_contact_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddContactRequestModel _$AddContactRequestModelFromJson(
        Map<String, dynamic> json) =>
    AddContactRequestModel(
      isAddContact: json['isAddContact'] as bool,
      isPrimaryNumber: json['isPrimaryNumber'] as bool,
      phoneType: json['phoneType'] as String,
      contactType: json['contactType'] as String,
      phoneNumber: json['phoneNumber'] as String,
      alternateCount: json['alternateCount'] as int,
      isPrimaryAddress: json['isPrimaryAddress'] as bool,
      cifNumber: json['cifNumber'] as String,
      accountDetailId: json['accountDetailId'] as int,
      cityId: json['cityId'] as int,
      city: json['city'] as String,
      countryId: json['countryId'] as int,
      country: json['country'] as String,
      source: json['source'] as String,
      stateId: json['stateId'] as int,
      state: json['state'] as String,
      zipCode: json['zipCode'] as String,
      addressLine1: json['addressLine1'] as String,
      addressLine2: json['addressLine2'] as String,
      addressLine3: json['addressLine3'] as String,
      addressType: json['addressType'] as String,
    );

Map<String, dynamic> _$AddContactRequestModelToJson(
        AddContactRequestModel instance) =>
    <String, dynamic>{
      'isAddContact': instance.isAddContact,
      'isPrimaryNumber': instance.isPrimaryNumber,
      'phoneType': instance.phoneType,
      'contactType': instance.contactType,
      'phoneNumber': instance.phoneNumber,
      'alternateCount': instance.alternateCount,
      'isPrimaryAddress': instance.isPrimaryAddress,
      'cifNumber': instance.cifNumber,
      'accountDetailId': instance.accountDetailId,
      'cityId': instance.cityId,
      'city': instance.city,
      'countryId': instance.countryId,
      'country': instance.country,
      'source': instance.source,
      'stateId': instance.stateId,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'addressType': instance.addressType,
    };
