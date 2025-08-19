import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "notifications_response_model.g.dart";

@JsonSerializable()
class NotificationsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late List<NotificationsData>? notificationData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  NotificationsResponseModel({
    required this.status,
    required this.notificationData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory NotificationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsResponseModelToJson(this);
}

@JsonSerializable()
class NotificationsData {
  @JsonKey(name: "notification-data", defaultValue: [])
  late List<NotificationsListData>? notificationsListData;

  @JsonKey(name: "notification-type")
  late String? notificationsType;

  NotificationsData({this.notificationsType, this.notificationsListData});

  factory NotificationsData.fromJson(Map<String, dynamic> json) =>
      _$NotificationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsDataToJson(this);
}

@JsonSerializable()
class NotificationsListData {
  @JsonKey(name: "notificationid", defaultValue: 0)
  late int? notificationId;

  @JsonKey(name: "notificationdateepoch", defaultValue: 0)
  late int? notificationDateEpoch;

  @JsonKey(name: "loanaccountnumber", defaultValue: "")
  late String? loanAccountNumber;

  @JsonKey(name: "notificationdatetime")
  late DateTime? notificationDateTime;

  @JsonKey(name: "applicationId")
  late String? applicationId;

  @JsonKey(name: "receiptno", defaultValue: "")
  late String? receiptNo;

  @JsonKey(name: "notificationtype", defaultValue: "")
  late String? notificationType;

  @JsonKey(name: "errorreporteddate", defaultValue: "")
  late String? errorReportedDate;

  @JsonKey(name: "ticketid", defaultValue: "")
  late String? ticketid;

  @JsonKey(name: "allocateduser", defaultValue: "")
  late String? allocateduser;

  @JsonKey(name: "ticketstatus", defaultValue: "")
  late String? ticketstatus;

  @JsonKey(name: "noofreceipts", defaultValue: 0)
  late int? noOfReceipts;

  @JsonKey(name: "username", defaultValue: "")
  late String? userName;

  @JsonKey(name: "contactno", defaultValue: "")
  late String? contactNo;

  @JsonKey(name: "pisnumber", defaultValue: "")
  late String? pisNumber;

  @JsonKey(name: "rejecteddate", defaultValue: "")
  late String? rejectedDate;

  @JsonKey(name: "subdisposition", defaultValue: "")
  late String? subDisposition;

  @JsonKey(name: "notificationtitle", defaultValue: "")
  late String? notificationtitle;

  @JsonKey(name: "notificationsubtype", defaultValue: "")
  late String? notificationSubtype;

  @JsonKey(name: "addressorcontacttype", defaultValue: "")
  late String? addressOrContactType;

  @JsonKey(name: "nachstatus", defaultValue: "")
  late String? nachStatus;

  @JsonKey(name: "nachmode", defaultValue: "")
  late String? nachMode;

  @JsonKey(name: "srVisitStatus", defaultValue: "")
  late String? srVisitStatus;

  @JsonKey(name: "srVisitActDate", defaultValue: "")
  late String? srVisitActDate;

  NotificationsListData({
    this.notificationId,
    this.notificationDateEpoch,
    this.loanAccountNumber,
    this.notificationDateTime,
    this.receiptNo,
    this.notificationType,
    this.allocateduser,
    this.ticketid,
    this.ticketstatus,
    this.errorReportedDate,
    this.noOfReceipts,
    this.userName,
    this.contactNo,
    this.pisNumber,
    this.rejectedDate,
    this.subDisposition,
    this.notificationSubtype,
    this.addressOrContactType,
    this.nachStatus,
    this.nachMode,
    this.notificationtitle,
    this.srVisitStatus,
    this.srVisitActDate,
  });

  factory NotificationsListData.fromJson(Map<String, dynamic> json) =>
      _$NotificationsListDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsListDataToJson(this);
}
