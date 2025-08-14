// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assigned_task_cpv_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssignedTaskCPVResp _$AssignedTaskCPVRespFromJson(Map<String, dynamic> json) =>
    AssignedTaskCPVResp(
      status: json['status'] as String?,
      cpvList: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => AssignedTaskCPVDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String?,
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AssignedTaskCPVRespToJson(
        AssignedTaskCPVResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.cpvList,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

AssignedTaskCPVDetails _$AssignedTaskCPVDetailsFromJson(
        Map<String, dynamic> json) =>
    AssignedTaskCPVDetails(
      customerId: json['customerId'] as String?,
      firstName: json['firstName'] as String?,
      middleName: json['middleName'] as String?,
      lastName: json['lastName'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      customerType: json['customerType'] as String?,
      addresses: (json['addresses'] as List<dynamic>?)
          ?.map((e) =>
              AssignedAddressesDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AssignedTaskCPVDetailsToJson(
        AssignedTaskCPVDetails instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'mobileNumber': instance.mobileNumber,
      'customerType': instance.customerType,
      'addresses': instance.addresses,
    };

AssignedAddressesDetails _$AssignedAddressesDetailsFromJson(
        Map<String, dynamic> json) =>
    AssignedAddressesDetails(
      cpvId: json['cpvId'] as String?,
      addressType: json['addressType'] as String?,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      addressLine3: json['addressLine3'] as String?,
      city: json['city'] as String?,
      taluka: json['taluka'] as String?,
      district: json['district'] as String?,
      state: json['state'] as String?,
      pincode: json['pincode'] as String?,
      cityCode: json['cityCode'] as String?,
      talukCode: json['talukCode'] as String?,
      cpvStatus: json['cpvStatus'] as String?,
      assignerRemark: json['assignerRemark'] as String?,
      assigneeName: json['assigneeName'] as String?,
      assigneeMobileNumber: json['assigneeMobileNumber'] as String?,
    )
      ..assignerName = json['assignerName'] as String?
      ..assignerMobileNumber = json['assignerMobileNumber'] as String?;

Map<String, dynamic> _$AssignedAddressesDetailsToJson(
        AssignedAddressesDetails instance) =>
    <String, dynamic>{
      'cpvId': instance.cpvId,
      'addressType': instance.addressType,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'city': instance.city,
      'taluka': instance.taluka,
      'district': instance.district,
      'state': instance.state,
      'pincode': instance.pincode,
      'cityCode': instance.cityCode,
      'talukCode': instance.talukCode,
      'cpvStatus': instance.cpvStatus,
      'assignerRemark': instance.assignerRemark,
      'assignerName': instance.assignerName,
      'assignerMobileNumber': instance.assignerMobileNumber,
      'assigneeName': instance.assigneeName,
      'assigneeMobileNumber': instance.assigneeMobileNumber,
    };
