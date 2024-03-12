import "package:equatable/equatable.dart";

class NotificationEntity extends Equatable {
  final String? notificationId;
  final String? notificationType;
  final List<String?>? loanAccounts;
  final String? notificationTime;
  final String? notificationTitle;
  final String? notificationContent;
  bool? isNotificationReadByUser;

  NotificationEntity({
    this.notificationId,
    this.notificationType,
    this.loanAccounts,
    this.notificationTime,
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
        notificationTitle,
        notificationContent,
        isNotificationReadByUser,
      ];
}
