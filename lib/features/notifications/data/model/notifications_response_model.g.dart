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
      notificationId: (json['notificationid'] as num?)?.toInt() ?? 0,
      notificationDateEpoch:
          (json['notificationdateepoch'] as num?)?.toInt() ?? 0,
      loanAccountNumber: json['loanaccountnumber'] as String? ?? '',
      notificationDateTime: json['notificationdatetime'] == null
          ? null
          : DateTime.parse(json['notificationdatetime'] as String),
      receiptNo: json['receiptno'] as String? ?? '',
      notificationType: json['notificationtype'] as String? ?? '',
      allocateduser: json['allocateduser'] as String? ?? '',
      ticketid: json['ticketid'] as String? ?? '',
      ticketstatus: json['ticketstatus'] as String? ?? '',
      errorReportedDate: json['errorreporteddate'] as String? ?? '',
      noOfReceipts: (json['noofreceipts'] as num?)?.toInt() ?? 0,
      userName: json['username'] as String? ?? '',
      contactNo: json['contactno'] as String? ?? '',
      pisNumber: json['pisnumber'] as String? ?? '',
      rejectedDate: json['rejecteddate'] as String? ?? '',
      subDisposition: json['subdisposition'] as String? ?? '',
      notificationSubtype: json['notificationsubtype'] as String? ?? '',
      addressOrContactType: json['addressorcontacttype'] as String? ?? '',
      nachStatus: json['nachstatus'] as String? ?? '',
      nachMode: json['nachmode'] as String? ?? '',
      notificationtitle: json['notificationtitle'] as String? ?? '',
      srVisitStatus: json['srVisitStatus'] as String? ?? '',
      srVisitActDate: json['srVisitActDate'] as String? ?? '',
    )..applicationId = json['applicationId'] as String?;

Map<String, dynamic> _$NotificationsListDataToJson(
        NotificationsListData instance) =>
    <String, dynamic>{
      'notificationid': instance.notificationId,
      'notificationdateepoch': instance.notificationDateEpoch,
      'loanaccountnumber': instance.loanAccountNumber,
      'notificationdatetime': instance.notificationDateTime?.toIso8601String(),
      'applicationId': instance.applicationId,
      'receiptno': instance.receiptNo,
      'notificationtype': instance.notificationType,
      'errorreporteddate': instance.errorReportedDate,
      'ticketid': instance.ticketid,
      'allocateduser': instance.allocateduser,
      'ticketstatus': instance.ticketstatus,
      'noofreceipts': instance.noOfReceipts,
      'username': instance.userName,
      'contactno': instance.contactNo,
      'pisnumber': instance.pisNumber,
      'rejecteddate': instance.rejectedDate,
      'subdisposition': instance.subDisposition,
      'notificationtitle': instance.notificationtitle,
      'notificationsubtype': instance.notificationSubtype,
      'addressorcontacttype': instance.addressOrContactType,
      'nachstatus': instance.nachStatus,
      'nachmode': instance.nachMode,
      'srVisitStatus': instance.srVisitStatus,
      'srVisitActDate': instance.srVisitActDate,
    };
