import "package:equatable/equatable.dart";

class NotificationEntity extends Equatable{
  final String? notificationType;
  final List<int?>? notificationIds;
  final String? notificationTime;
  final String? notificationTitle;
  final String? notificationContent;
  bool? isNotificationReadByUser;

  NotificationEntity({
    this.notificationType,
    this.notificationIds,
    this.notificationTime,
    this.notificationTitle,
    this.notificationContent,
    this.isNotificationReadByUser,
  });

  @override
  List<Object?> get props => [notificationType,
    notificationIds,
    notificationTime,
    notificationTitle,
    notificationContent,
    isNotificationReadByUser,];

}
