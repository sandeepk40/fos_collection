// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_address_req_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddAddressRequestModel _$AddAddressRequestModelFromJson(
        Map<String, dynamic> json) =>
    AddAddressRequestModel(
      isPrimaryNumber: json['isPrimaryNumber'] as bool?,
      isPrimaryAddress: json['isPrimaryAddress'] as bool?,
      isAddContact: json['isAddContact'] as bool?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zipCode: json['zipCode'] as String?,
      addressType: json['addressType'] as String?,
      contactType: json['contactType'] as String?,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      addressLine3: json['addressLine3'] as String?,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      cityCode: json['cityCode'] as String?,
      taluka: json['taluka'] as String?,
      hpaNo: json['hpaNo'] as String?,
      clusterId: json['cifNumber'] as String?,
      email: json['email'] as String?,
      isUnverified: json['isUnverified'] as bool?,
      verify: json['verify'] as bool?,
    );

Map<String, dynamic> _$AddAddressRequestModelToJson(
        AddAddressRequestModel instance) =>
    <String, dynamic>{
      'isPrimaryNumber': instance.isPrimaryNumber,
      'isPrimaryAddress': instance.isPrimaryAddress,
      'isAddContact': instance.isAddContact,
      'city': instance.city,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'phoneNumber': instance.phoneNumber,
      'cityCode': instance.cityCode,
      'hpaNo': instance.hpaNo,
      'addressType': instance.addressType,
      'contactType': instance.contactType,
      'taluka': instance.taluka,
      'cifNumber': instance.clusterId,
      'email': instance.email,
      'isUnverified': instance.isUnverified,
      'verify': instance.verify,
    };
