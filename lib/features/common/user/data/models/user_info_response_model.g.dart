// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoResponseModel _$UserInfoResponseModelFromJson(
        Map<String, dynamic> json) =>
    UserInfoResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : UserInfoResponseData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserInfoResponseModelToJson(
        UserInfoResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

UserInfoResponseData _$UserInfoResponseDataFromJson(
        Map<String, dynamic> json) =>
    UserInfoResponseData(
      userData: json['user'] == null
          ? null
          : UserData.fromJson(json['user'] as Map<String, dynamic>),
      reporteesList: (json['directReportsWithName'] as List<dynamic>?)
              ?.map((e) => Reportee.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      directReports: (json['directReports'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      rolesData:
          (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              [],
    );

Map<String, dynamic> _$UserInfoResponseDataToJson(
        UserInfoResponseData instance) =>
    <String, dynamic>{
      'user': instance.userData,
      'directReportsWithName': instance.reporteesList,
      'directReports': instance.directReports,
      'roles': instance.rolesData,
    };

Reportee _$ReporteeFromJson(Map<String, dynamic> json) => Reportee(
      sapCode: json['sapCode'] as String?,
      userName: json['userName'] as String?,
    );

Map<String, dynamic> _$ReporteeToJson(Reportee instance) => <String, dynamic>{
      'sapCode': instance.sapCode,
      'userName': instance.userName,
    };

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
      empCode: json['empCode'] as String? ?? '',
      name: json['name'] as String? ?? '',
      designationCode: json['designationCode'] as String? ?? '',
      branchCode: json['branchCode'] as String? ?? '',
      mailId: json['mailId'] as String? ?? '',
      mobileNo: json['mobileNo'] as String? ?? '',
      reportingTo: json['reportingTo'] as String? ?? '',
      verticalCode: json['verticalCode'] as String? ?? '',
      operationCategory: json['operationCategory'] as String? ?? '',
      active: json['active'] as String? ?? 'A',
      endDate: json['endDate'] as String? ?? '',
      isConsentRequired: json['isConsentRequired'] as bool? ?? true,
      isLmsActive: json['isLmsActive'] as bool? ?? false,
      isFinoneActive: json['isFinoneActive'] as bool? ?? false,
    );

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
      'empCode': instance.empCode,
      'name': instance.name,
      'designationCode': instance.designationCode,
      'branchCode': instance.branchCode,
      'mailId': instance.mailId,
      'mobileNo': instance.mobileNo,
      'reportingTo': instance.reportingTo,
      'verticalCode': instance.verticalCode,
      'isConsentRequired': instance.isConsentRequired,
      'endDate': instance.endDate,
      'active': instance.active,
      'operationCategory': instance.operationCategory,
      'isLmsActive': instance.isLmsActive,
      'isFinoneActive': instance.isFinoneActive,
    };
