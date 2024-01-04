import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "notifications_response_model.g.dart";

@JsonSerializable()
class NotificationsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late List<NotificationsCategory>? notificationsCategory;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  NotificationsResponseModel({
    required this.status,
    required this.notificationsCategory,
    this.errorCode = "",
    this.errorResponse,
  });

  factory NotificationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsResponseModelToJson(this);
}

@JsonSerializable()
class NotificationsCategory {
  @JsonKey(name: "notification-data", defaultValue: [])
  late List<NotificationsListData>? notificationsListData;

  @JsonKey(name: "notification-type")
  late String? notificationsType;


  NotificationsCategory({this.notificationsType,this.notificationsListData});

  factory NotificationsCategory.fromJson(Map<String, dynamic> json) =>
      _$NotificationsCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsCategoryToJson(this);
}

@JsonSerializable()
class NotificationsListData {
  @JsonKey(name: "notificationid")
  late int? notificationId;

  @JsonKey(name: "notificationdateepoch")
  late DateTime? notificationDateEpoch;
  
  @JsonKey(name: "loanaccountnumber")
  late String? loanAccountNumber;


  NotificationsListData(
      {this.notificationId,
      this.notificationDateEpoch,
      this.loanAccountNumber});

  factory NotificationsListData.fromJson(Map<String, dynamic> json) =>
      _$NotificationsListDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsListDataToJson(this);
}
