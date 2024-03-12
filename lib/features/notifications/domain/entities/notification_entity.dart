import "package:equatable/equatable.dart";

class NotificationEntity extends Equatable {
  final String? notificationId;
  final String? notificationType;
  final List<String?>? loanAccounts;
  final String? notificationTime;
  bool? isNotificationReadByUser;
  final String? receiptNo;
  final String? errorReportedDate;

  NotificationEntity(
      {this.notificationId,
      this.notificationType,
      this.loanAccounts,
      this.notificationTime,
      this.isNotificationReadByUser,
      this.receiptNo,
      this.errorReportedDate});

  @override
  List<Object?> get props => [
        notificationId,
        notificationType,
        loanAccounts,
        notificationTime,
        isNotificationReadByUser,
        receiptNo,
        errorReportedDate
      ];
}
