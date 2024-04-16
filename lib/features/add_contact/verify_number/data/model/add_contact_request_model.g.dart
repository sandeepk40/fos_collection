// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_contact_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddContactRequestModel _$AddContactRequestModelFromJson(
        Map<String, dynamic> json) =>
    AddContactRequestModel(
      isPrimaryNumber: json['isPrimaryNumber'] as bool?,
      primaryAddress: json['primaryAddress'] as bool?,
      isAddContact: json['isAddContact'] as bool?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zipCode: json['zipCode'] as String?,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      addressLine3: json['addressLine3'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      addressType: json['addressType'] as String?,
      cityCode: json['cityCode'] as String?,
      hpaNo: json['hpaNo'] as String?,
    );

Map<String, dynamic> _$AddContactRequestModelToJson(
        AddContactRequestModel instance) =>
    <String, dynamic>{
      'isPrimaryNumber': instance.isPrimaryNumber,
      'primaryAddress': instance.primaryAddress,
      'isAddContact': instance.isAddContact,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'phoneNumber': instance.phoneNumber,
      'addressType': instance.addressType,
      'cityCode': instance.cityCode,
      'hpaNo': instance.hpaNo,
    };
