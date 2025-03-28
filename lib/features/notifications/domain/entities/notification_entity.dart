import "package:equatable/equatable.dart";

class NotificationEntity extends Equatable {
  final String? notificationId;
  final String? notificationType;
  final String? notificationTitle;
  final List<String?>? loanAccounts;
  final String? notificationTime;
  bool? isNotificationReadByUser;
  final String? receiptNo;
  final String? errorReportedDate;
  final String? ticketid;
  final String? allocateduser;
  final String? ticketstatus;
  final String? userName; //FE Name
  final int? noOfReceipts;
  final String? contactNo; //FE contact number
  final String? pisNumber;
  final String? rejectedDate; //rejected pis Date
  final String? loanAccountNumber;
  final String? subDisposition;
  final String? notificationSubtype;
  final String? addressOrContactType;
  final String? nachStatus;
  final String? nachMode;
  final String? srVisitStatus;
  final String? srVisitActDate;


  NotificationEntity(
      {this.notificationId,
      this.notificationType,
      this.loanAccounts,
      this.notificationTitle,
      this.notificationTime,
      this.isNotificationReadByUser,
      this.receiptNo,
      this.ticketid,
      this.allocateduser,
      this.ticketstatus,
      this.errorReportedDate,
      this.noOfReceipts,
      this.contactNo,
      this.userName,
      this.rejectedDate,
      this.pisNumber,
      this.loanAccountNumber,
      this.subDisposition,
      this.notificationSubtype,
      this.addressOrContactType,
      this.nachStatus,
      this.nachMode,
      this.srVisitStatus,
      this.srVisitActDate});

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
        ticketstatus,
        userName,
        contactNo,
        noOfReceipts,
        pisNumber,
        rejectedDate,
        loanAccountNumber,
        subDisposition,
        notificationSubtype,
        addressOrContactType,
        nachStatus,
        nachMode,
        srVisitStatus,
        srVisitActDate
      ];
}
