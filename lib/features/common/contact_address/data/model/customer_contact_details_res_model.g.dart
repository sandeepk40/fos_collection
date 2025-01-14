// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_contact_details_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerContactDetailsResponseModel
    _$CustomerContactDetailsResponseModelFromJson(Map<String, dynamic> json) =>
        CustomerContactDetailsResponseModel(
          status: json['status'] as String? ?? '',
          errorCode: json['errorCode'] as String? ?? '',
          errorResponse: json['errorResponse'] == null
              ? null
              : ErrorResponse.fromJson(
                  json['errorResponse'] as Map<String, dynamic>),
          customerContactAddressDetails: json['data'] == null
              ? null
              : CustomerContactAddressDetails.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$CustomerContactDetailsResponseModelToJson(
        CustomerContactDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
      'data': instance.customerContactAddressDetails?.toJson(),
    };

CustomerContactAddressDetails _$CustomerContactAddressDetailsFromJson(
        Map<String, dynamic> json) =>
    CustomerContactAddressDetails(
      customerContactDetails: (json['customerContactDetails'] as List<dynamic>?)
          ?.map(
              (e) => CustomerContactDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      customerAddressDetails: (json['customerAddressDetails'] as List<dynamic>?)
          ?.map(
              (e) => CustomerAddressDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CustomerContactAddressDetailsToJson(
        CustomerContactAddressDetails instance) =>
    <String, dynamic>{
      'customerContactDetails':
          instance.customerContactDetails?.map((e) => e.toJson()).toList(),
      'customerAddressDetails':
          instance.customerAddressDetails?.map((e) => e.toJson()).toList(),
    };

CustomerContactDetails _$CustomerContactDetailsFromJson(
        Map<String, dynamic> json) =>
    CustomerContactDetails(
      phoneNumber: json['phoneNumber'] as String? ?? '',
      loanaccountnumber: json['loanaccountnumber'] as String? ?? '',
      clusterId: json['clusterId'] as String? ?? '',
      contactid: (json['contactid'] as num?)?.toInt() ?? 0,
      createdDt: json['createdDt'] as String? ?? '',
      isContactInvalid: json['isContactInvalid'] as bool? ?? false,
      isMobileNo: json['isMobileNo'] as bool? ?? false,
      phoneType: json['phoneType'] as String? ?? '',
      updatedDt: json['updatedDt'] as String? ?? '',
      isUnverified: json['isUnverified'] as bool? ?? false,
    );

Map<String, dynamic> _$CustomerContactDetailsToJson(
        CustomerContactDetails instance) =>
    <String, dynamic>{
      'contactid': instance.contactid,
      'loanaccountnumber': instance.loanaccountnumber,
      'clusterId': instance.clusterId,
      'phoneNumber': instance.phoneNumber,
      'phoneType': instance.phoneType,
      'isMobileNo': instance.isMobileNo,
      'isContactInvalid': instance.isContactInvalid,
      'createdDt': instance.createdDt,
      'updatedDt': instance.updatedDt,
      'isUnverified': instance.isUnverified,
    };

CustomerAddressDetails _$CustomerAddressDetailsFromJson(
        Map<String, dynamic> json) =>
    CustomerAddressDetails(
      createdDt: json['createdDt'] as String? ?? '',
      clusterId: json['clusterId'] as String? ?? '',
      state: json['state'] as String? ?? '',
      addressLine1: json['addressLine1'] as String? ?? '',
      addressLine2: json['addressLine2'] as String? ?? '',
      addressLine3: json['addressLine3'] as String? ?? '',
      city: json['city'] as String? ?? '',
      addressType: json['addressType'] as String? ?? '',
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      zipCode: json['zipCode'] as String? ?? '',
      addressId: (json['addressId'] as num?)?.toInt() ?? 0,
      isAdressInvalid: json['isAdressInvalid'] as bool? ?? false,
      updateddt: json['updateddt'] as String? ?? '',
    );

Map<String, dynamic> _$CustomerAddressDetailsToJson(
        CustomerAddressDetails instance) =>
    <String, dynamic>{
      'addressId': instance.addressId,
      'loanAccountNumber': instance.loanAccountNumber,
      'clusterId': instance.clusterId,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'addressType': instance.addressType,
      'createdDt': instance.createdDt,
      'updateddt': instance.updateddt,
      'isAdressInvalid': instance.isAdressInvalid,
    };
