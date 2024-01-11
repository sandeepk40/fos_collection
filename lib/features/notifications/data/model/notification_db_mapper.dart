import "dart:collection";

import "package:realm/realm.dart";

import "notifications_db.dart";
import "notifications_response_model.dart";

class NotificationDbMapper {
  List<NotificationsDB> transformNotifications(
      List<NotificationsData> receivedNotifications) {
    List<NotificationsDB> notificationDBDataList = [];
    List<String?>? notificationCategories = receivedNotifications
        .map((notification) => notification.notificationsType)
        .toSet()
        .toList();
    if (notificationCategories.isNotEmpty) {
      HashMap<String, List<NotificationsListData>> map = HashMap();
      for (var element in notificationCategories) {
        if (element?.isNotEmpty == true) {
          List<NotificationsData> categorisedNotifications =
              receivedNotifications
                  .where((notification) =>
                      notification.notificationsType == element)
                  .toList();
          List<NotificationsListData> categorisedClubbedNotification = [];
          for (var element in categorisedNotifications) {
            element.notificationsListData?.forEach((element) {
              categorisedClubbedNotification.add(element);
            });
          }
          map[element!] = categorisedClubbedNotification;
        }
      }

      for (var key in map.keys) {
        var element = map[key];
        if (element != null) {
          notificationDBDataList.add(NotificationsDB(ObjectId().toString(),
              notificationType: key,
              notificationTime: _getMostUpdatedNotificationTime(element),
              isNotificationRead: false,
              notifications: _getLoanAccounts(element)));
        }
      }
    }
    return notificationDBDataList;
  }

  int? _getMostUpdatedNotificationTime(
      List<NotificationsListData> notificationsData) {
    return notificationsData.first.notificationDateEpoch;
  }

  Iterable<NotificationDetailDB> _getLoanAccounts(
      List<NotificationsListData> notificationsData) {
    return notificationsData.map((data) => NotificationDetailDB(
        data.notificationId ?? -1, data.loanAccountNumber ?? "",
        notificationTime: data.notificationDateEpoch));
  }
}
