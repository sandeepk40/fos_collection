// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountDetailsResponseModel _$AccountDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    AccountDetailsResponseModel(
      status: json['status'] as String,
      accountData: AccountData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountDetailsResponseModelToJson(
        AccountDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.accountData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AccountData _$AccountDataFromJson(Map<String, dynamic> json) => AccountData(
      accountDetails: (json['accountdetails'] as List<dynamic>?)
          ?.map((e) => AccountDetailsData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AccountDataToJson(AccountData instance) =>
    <String, dynamic>{
      'accountdetails': instance.accountDetails,
    };

AccountDetailsData _$AccountDetailsDataFromJson(Map<String, dynamic> json) =>
    AccountDetailsData(
      loanAccountNumber: json['loanAccountNumber'] as String?,
      primaryBorrower: json['primaryBorrower'] == null
          ? null
          : PrimaryBorrower.fromJson(
              json['primaryBorrower'] as Map<String, dynamic>),
      coBorrowers: (json['coborrowers'] as List<dynamic>?)
          ?.map((e) => CoBorrowers.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AccountDetailsDataToJson(AccountDetailsData instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'primaryBorrower': instance.primaryBorrower,
      'coborrowers': instance.coBorrowers,
    };

PrimaryBorrower _$PrimaryBorrowerFromJson(Map<String, dynamic> json) =>
    PrimaryBorrower(
      photo: json['photo'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      clusterId: json['clusterId'] as String? ?? '',
      fatherName: json['fatherName'] as String? ?? '',
      permanentAddress: json['permanentAddress'] == null
          ? null
          : Address.fromJson(json['permanentAddress'] as Map<String, dynamic>),
      currentAddress: json['currentAddress'] == null
          ? null
          : Address.fromJson(json['currentAddress'] as Map<String, dynamic>),
      officeAddress: json['officeAddress'] == null
          ? null
          : Address.fromJson(json['officeAddress'] as Map<String, dynamic>),
      mobileNumber: json['mobileNumber'] as String? ?? '',
      altMobileNumber: json['altMobileNumber'] as String? ?? '',
      segment: json['segment'] as String? ?? '',
      segmentSubType: json['segmentSubType'] as String? ?? '',
      isIndividual: json['isIndividual'] as bool? ?? false,
      constitution: json['constitution'] as String? ?? '',
      representativeDesignation:
          json['representativeDesignation'] as String? ?? '',
      officePhoneNo: json['officePhoneNo'] as String? ?? '',
      representativeEmail: json['representativeEmail'] as String? ?? '',
      representativeMobileNo: json['representativeMobileNo'] as String? ?? '',
      representativeName: json['representativeName'] as String? ?? '',
      entityName: json['entityName'] as String? ?? '',
      placeOfBusinessAddress: json['placeOfBusinessAddress'] == null
          ? null
          : Address.fromJson(
              json['placeOfBusinessAddress'] as Map<String, dynamic>),
      registeredAddress: json['registeredAddress'] == null
          ? null
          : Address.fromJson(json['registeredAddress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PrimaryBorrowerToJson(PrimaryBorrower instance) =>
    <String, dynamic>{
      'photo': instance.photo,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'clusterId': instance.clusterId,
      'isIndividual': instance.isIndividual,
      'representativeName': instance.representativeName,
      'constitution': instance.constitution,
      'entityName': instance.entityName,
      'representativeDesignation': instance.representativeDesignation,
      'representativeMobileNo': instance.representativeMobileNo,
      'representativeEmail': instance.representativeEmail,
      'officePhoneNo': instance.officePhoneNo,
      'registeredAddress': instance.registeredAddress,
      'placeOfBusinessAddress': instance.placeOfBusinessAddress,
      'fatherName': instance.fatherName,
      'permanentAddress': instance.permanentAddress,
      'currentAddress': instance.currentAddress,
      'officeAddress': instance.officeAddress,
      'mobileNumber': instance.mobileNumber,
      'altMobileNumber': instance.altMobileNumber,
      'segment': instance.segment,
      'segmentSubType': instance.segmentSubType,
    };

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      addressLine1: json['addressLine1'] as String? ?? '',
      addressLine2: json['addressLine2'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'city': instance.city,
      'state': instance.state,
    };

CoBorrowers _$CoBorrowersFromJson(Map<String, dynamic> json) => CoBorrowers(
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      permanentAddress: json['permanentAddress'] == null
          ? null
          : Address.fromJson(json['permanentAddress'] as Map<String, dynamic>),
      currentAddress: json['currentAddress'] == null
          ? null
          : Address.fromJson(json['currentAddress'] as Map<String, dynamic>),
      mobileNumber: json['mobilenumber'] as String? ?? '',
    );

Map<String, dynamic> _$CoBorrowersToJson(CoBorrowers instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'permanentAddress': instance.permanentAddress,
      'currentAddress': instance.currentAddress,
      'mobilenumber': instance.mobileNumber,
    };
