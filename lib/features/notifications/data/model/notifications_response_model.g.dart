// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsResponseModel _$NotificationsResponseModelFromJson(
        Map<String, dynamic> json) =>
    NotificationsResponseModel(
      status: json['status'] as String? ?? '',
      notificationData: (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationsData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationsResponseModelToJson(
        NotificationsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.notificationData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

NotificationsData _$NotificationsDataFromJson(Map<String, dynamic> json) =>
    NotificationsData(
      notificationsType: json['notification-type'] as String?,
      notificationsListData: (json['notification-data'] as List<dynamic>?)
              ?.map((e) =>
                  NotificationsListData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$NotificationsDataToJson(NotificationsData instance) =>
    <String, dynamic>{
      'notification-data': instance.notificationsListData,
      'notification-type': instance.notificationsType,
    };

NotificationsListData _$NotificationsListDataFromJson(
        Map<String, dynamic> json) =>
    NotificationsListData(
      notificationId: json['notificationid'] as int?,
      notificationDateEpoch: json['notificationdateepoch'] as int?,
      loanAccountNumber: json['loanaccountnumber'] as String?,
    );

Map<String, dynamic> _$NotificationsListDataToJson(
        NotificationsListData instance) =>
    <String, dynamic>{
      'notificationid': instance.notificationId,
      'notificationdateepoch': instance.notificationDateEpoch,
      'loanaccountnumber': instance.loanAccountNumber,
    };
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsResponseModel _$NotificationsResponseModelFromJson(
        Map<String, dynamic> json) =>
    NotificationsResponseModel(
      status: json['status'] as String? ?? '',
      notificationData: (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationsData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationsResponseModelToJson(
        NotificationsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.notificationData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

NotificationsData _$NotificationsDataFromJson(Map<String, dynamic> json) =>
    NotificationsData(
      notificationsType: json['notification-type'] as String?,
      notificationsListData: (json['notification-data'] as List<dynamic>?)
              ?.map((e) =>
                  NotificationsListData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$NotificationsDataToJson(NotificationsData instance) =>
    <String, dynamic>{
      'notification-data': instance.notificationsListData,
      'notification-type': instance.notificationsType,
    };

NotificationsListData _$NotificationsListDataFromJson(
        Map<String, dynamic> json) =>
    NotificationsListData(
      notificationId: json['notificationid'] as int?,
      notificationDateEpoch: json['notificationdateepoch'] as int?,
      loanAccountNumber: json['loanaccountnumber'] as String?,
    );

Map<String, dynamic> _$NotificationsListDataToJson(
        NotificationsListData instance) =>
    <String, dynamic>{
      'notificationid': instance.notificationId,
      'notificationdateepoch': instance.notificationDateEpoch,
      'loanaccountnumber': instance.loanAccountNumber,
    };
