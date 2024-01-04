import "dart:collection";
import "dart:core";
import "package:intl/intl.dart";
import "package:realm/realm.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/notification_entity.dart";
import "../../model/notifications_db.dart";

abstract class NotificationsDbDataSource {
  List<NotificationEntity> fetchNotifications();
  bool saveNotifications(List<NotificationsDB> filterData);
}

class NotificationsDbDataSourceImpl extends NotificationsDbDataSource {
  late Realm realm;

  NotificationsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            NotificationsDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<NotificationEntity> fetchNotifications() {
      var formedQuery = buildQuery();
      if (formedQuery?.isNotEmpty ?? false) {
        final notificationData = realm.query<NotificationsDB>(formedQuery!).toList();
        return userNotificationList(notificationData);
      }
    return [];
  }

  @override
  bool saveNotifications(List<NotificationsDB> notifications) {
    if (notifications.isEmpty) {
      return false;
    }

    try {
      realm.write(() {
        realm.addAll(notifications, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

 String? buildQuery() {
   DateTime now = DateTime.now();
   DateTime lastSevenDays = now.subtract(Duration(days: 7));

   return "notificationTime = $lastSevenDays TRUEPREDICATE SORT (notificationTime ASC)";
 }

  List<NotificationEntity> userNotificationList(List<NotificationsDB> notificationsData) {
    List<NotificationEntity> userNotifications = [];
    Set<String?>? keys = notificationsData.map((e) => e.notificationGroup).toSet();
    HashMap<String,List<NotificationsDB>> hourClubMap =  HashMap();
    for (var element in keys) {
      List<NotificationsDB> filteredNotifications = notificationsData.where((data) => data.notificationGroup == element!).toList();
      hourClubMap.putIfAbsent(element!,filteredNotifications as List<NotificationsDB> Function());
    }

    for (var element in hourClubMap.values) {
      Set<String?>? notificationCategoryAsKey = element.map((e) => e.notificationType).toSet();
      for (var elementOne in notificationCategoryAsKey) {
        List<NotificationsDB> filteredNotificationsOne = notificationsData.where((data) => data.notificationType == elementOne!).toList();
        userNotifications.add(
          NotificationEntity(
            notificationType: elementOne,
            notificationIds: getNotificationIDs(filteredNotificationsOne),
            notificationTime: getReadableDateTime(filteredNotificationsOne),
            notificationTitle: getReadableTitle(elementOne),
            notificationContent: getReadbleContent(elementOne,filteredNotificationsOne.length),
          )
        );
      }
    }

    return userNotifications;
  }

  String? getReadableDateTime(List<NotificationsDB> filteredNotificationsOne) {
    List<DateTime> dateTimeOfNotifications= <DateTime>[];
    for (var elementOne in filteredNotificationsOne) {
      if(elementOne.notificationTime != null){
        dateTimeOfNotifications.add(elementOne.notificationTime!);
      }
    }
    DateTime? dateTime = filteredNotificationsOne.first.notificationTime;
    bool isItSameDay =DateTimeHelper.isSameDay(DateTimeHelper.dayOfToday(),dateTime ?? DateTime.now());

    if(isItSameDay){
      return DateFormat('HH:mm').format(dateTime ?? DateTime.now());
    }
    return DateFormat('dd mmm, HH:mm').format(dateTime ?? DateTime.now());
  }

  String? getReadableTitle(String? elementOne) {
    switch(elementOne){
      case "allocationuser":
        return "New cases have been allocated to you";

      case "ccreferred":
        return "Call Center has referred cases to you.";
    }
  }

  String? getReadbleContent(String? elementOne, int count) {
    switch(elementOne){
      case "allocationuser":
        return "$count new cases have been allocated to you";

      case "ccreferred":
        return "Call Center has referred  $count new cases to you that require your action." ;
    }
  }

  List<int> getNotificationIDs(List<NotificationsDB> filteredNotificationsOne) {
    List<int> groupOfNotificationId = <int>[];
    for (var elementOne in filteredNotificationsOne) {
      groupOfNotificationId.add(elementOne.notificationId);
    }
    return groupOfNotificationId;
  }

}

