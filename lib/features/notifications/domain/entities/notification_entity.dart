import "package:equatable/equatable.dart";

class NotificationEntity extends Equatable{
  final String? notificationId;
  final String? notificationType;
  final List<String>? loanAccounts;
  final String? notificationTime;
  final int? notificationTimeStamp;
  final String? notificationTitle;
  final String? notificationContent;
  bool? isNotificationReadByUser;

  NotificationEntity({
    this.notificationId,
    this.notificationType,
    this.loanAccounts,
    this.notificationTime,
    this.notificationTimeStamp,
    this.notificationTitle,
    this.notificationContent,
    this.isNotificationReadByUser,
  });

  @override
  List<Object?> get props => [
    notificationId,
    notificationType,
    loanAccounts,
    notificationTime,
    notificationTimeStamp,
    notificationTitle,
    notificationContent,
    isNotificationReadByUser,];

}
