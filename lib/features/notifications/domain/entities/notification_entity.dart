import "package:equatable/equatable.dart";

class NotificationEntity extends Equatable {
  final String? notificationId;
  final String? notificationType;
  final List<String?>? loanAccounts;
  final String? notificationTime;
  bool? isNotificationReadByUser;
  final String? receiptNo;
  final String? errorReportedDate;
  final String? ticketid;
  final String? allocateduser;
  final String? ticketstatus;

  NotificationEntity(
      {this.notificationId,
      this.notificationType,
      this.loanAccounts,
      this.notificationTime,
      this.isNotificationReadByUser,
      this.receiptNo,
      this.ticketid,
      this.allocateduser,
      this.ticketstatus,
      this.errorReportedDate});

  @override
  List<Object?> get props => [
        notificationId,
        notificationType,
        loanAccounts,
        notificationTime,
        isNotificationReadByUser,
        receiptNo,
        errorReportedDate,
        ticketid,
        allocateduser,
        ticketstatus
      ];
}
