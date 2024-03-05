import "dart:collection";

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
      // HashMap<String, List<NotificationsListData>> map = HashMap();
      for (var element in notificationCategories) {
        if (element?.isNotEmpty == true) {
          List<NotificationsData> categorisedNotifications =
              receivedNotifications
                  .where((notification) =>
                      notification.notificationsType == element)
                  .toList();
          if (element == kReceiptWithErrorType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData item2
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: item2.notificationDateTime,
                    notificationType: element,
                    loanAccounts: [item2.loanAccountNumber],
                    isNotificationRead: false,
                    receiptNumber: item2.receiptNo,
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
