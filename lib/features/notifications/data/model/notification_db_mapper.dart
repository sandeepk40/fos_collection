import "package:realm/realm.dart";

import "package:database/collection/notifications/tables/collections_notifications_db.dart";
import "../../../../core/constants/app_strings.dart";
import "notifications_response_model.dart";

class NotificationDbMapper {
  List<CollectionsNotificationsDB> transformNotifications(
      List<NotificationsData> receivedNotifications) {
    List<CollectionsNotificationsDB> notificationDBDataList = [];
    List<String?>? notificationCategories = receivedNotifications
        .map((notification) => notification.notificationsType)
        .toSet()
        .toList();
    if (notificationCategories.isNotEmpty) {
      for (var element in notificationCategories) {
        if (element?.isNotEmpty == true) {
          List<NotificationsData> categorisedNotifications =
              receivedNotifications
                  .where((notification) =>
                      notification.notificationsType == element)
                  .toList();
          if (element == kReceiptWithErrorNotificationType ||
              element == kReceiptWithErrorAbmAcmNotificationType ||
              element == kRejectedPisForAbmAcmNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(ObjectId().toString(),
                      notificationTime:
                          data.notificationDateTime ?? DateTime.now().toLocal(),
                      notificationType: element,
                      loanAccounts: [data.loanAccountNumber],
                      isNotificationRead: false,
                      receiptNumber: data.receiptNo,
                      errorReportedDate: data.errorReportedDate,
                      userName: data.userName,
                      noOfReceipts: data.noOfReceipts,
                      contactNo: data.contactNo,
                      pisNumber: data.pisNumber,
                      rejectedDate: data.rejectedDate),
                );
              }
            }
          } else if (element == kHelpdeskNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    ticketid: data.ticketid,
                    allocateduser: data.allocateduser,
                    ticketstatus: data.ticketstatus,
                    isNotificationRead: false,
                    receiptNumber: data.receiptNo,
                  ),
                );
              }
            }
          } else if (element == kDispositionLinkedLoanNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    isNotificationRead: false,
                    subDisposition: data.subDisposition,
                    loanAccountNumber: data.loanAccountNumber,
                  ),
                );
              }
            }
          } else if (element == kPaymentLinkedLoanNotificationType ||
              element == kDatamartLinkedLoanNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    isNotificationRead: false,
                    notificationSubtype: data.notificationSubtype,
                    loanAccountNumber: data.loanAccountNumber,
                  ),
                );
              }
            }
          } else if (element == kAccountLinkedLoanNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    isNotificationRead: false,
                    notificationSubtype: data.notificationSubtype,
                    loanAccountNumber: data.loanAccountNumber,
                    addressOrContactType: data.addressOrContactType,
                  ),
                );
              }
            }
          }else if (element == kNACHNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
              in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    isNotificationRead: false,
                    nachStatus: data.nachStatus,
                    nachMode: data.nachMode,
                    allocateduser: data.allocateduser,
                    loanAccountNumber: data.loanAccountNumber,
                  ),
                );
              }
            }
          } else {
            List<NotificationsListData> categorisedClubbedNotification = [];
            for (var element in categorisedNotifications) {
              element.notificationsListData?.forEach((element) {
                categorisedClubbedNotification.add(element);
              });
            }

            notificationDBDataList.add(
              CollectionsNotificationsDB(
                ObjectId().toString(),
                notificationTime: _getMostUpdatedNotificationTime(
                    categorisedClubbedNotification),
                notificationType: element,
                loanAccounts:
                    _getLoanAccounts(categorisedClubbedNotification) ?? [],
                isNotificationRead: false,
              ),
            );
          }
        }
      }
    }
    return notificationDBDataList;
  }

  DateTime _getMostUpdatedNotificationTime(
      List<NotificationsListData> notificationList) {
    DateTime currentDate =
        notificationList.last.notificationDateTime ?? DateTime.now().toLocal();
    currentDate = DateTime(currentDate.year, currentDate.month, currentDate.day,
        currentDate.hour, currentDate.minute);
    return currentDate;
  }

  Iterable<String?>? _getLoanAccounts(
      List<NotificationsListData> notificationsData) {
    return notificationsData.map((data) => data.loanAccountNumber);
  }
}
