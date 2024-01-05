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
  //bool saveNotifications(List<NotificationsDB> notifications);
  bool saveGroupNotifications(List<NotificationsDB> notifications);
 // bool markNotificationsAsRead(String notificationId);
}

class NotificationsDbDataSourceImpl extends NotificationsDbDataSource {
  late Realm realm;

  NotificationsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            NotificationsDB.schema,
            NotificationDetailDB.schema
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<NotificationEntity> fetchNotifications() {
    var formedQuery = buildQuery();
    if (formedQuery?.isNotEmpty ?? false) {
      final notificationData =
          realm.query<NotificationsDB>(formedQuery!).toList();
      return userNotificationList(notificationData).toList();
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

    return "notificationTime = $lastSevenDays TRUEPREDICATE SORT (notificationTime DESC)";
  }

  /*List<NotificationEntity> userNotificationList(List<NotificationsDB> notificationsData) {
    List<NotificationEntity> userNotifications = [];
    Set<String?>? keys = notificationsData.map((e) => e.notificationGroup).toSet();
    HashMap<String,List<NotificationsDB>> hourClubMap =  HashMap();
    for (var element in keys) {
      List<NotificationsDB> filteredNotifications = notificationsData.where((data) => data.notificationGroup == element!).toList();
      hourClubMap.putIfAbsent(element!,filteredNotifications as List<NotificationsDB> Function());
    }

    for (var element in hourClubMap.values) {
      Set<String?>? notificationCategoryAsKey = element.map((e) => e.notificationType).toSet();
      for (var distinctCategory in notificationCategoryAsKey) {
        List<NotificationsDB> categorisedNotificationsUnRead = notificationsData.where((data) => data.notificationType == distinctCategory! && data.isNotificationRead == false).toList();
        List<NotificationsDB> categorisedNotificationsRead = notificationsData.where((data) => data.notificationType == distinctCategory! && data.isNotificationRead == true).toList();
        userNotifications.add(
          NotificationEntity(
            notificationType: distinctCategory,
            notificationIds: getNotificationIDs(categorisedNotificationsUnRead),
            notificationTime: getReadableDateTime(categorisedNotificationsUnRead),
            notificationTitle: getReadableTitle(distinctCategory),
            notificationContent: getReadbleContent(distinctCategory,categorisedNotificationsUnRead.length),
            loanAccounts: getListOfLoanAccounts(categorisedNotificationsUnRead)
          )
        );

        userNotifications.add(
            NotificationEntity(
              notificationType: distinctCategory,
              notificationIds: [],
              notificationTime: getReadableDateTime(categorisedNotificationsRead),
              notificationTitle: getReadableTitle(distinctCategory),
              notificationContent: getReadbleContent(distinctCategory,categorisedNotificationsRead.length),
              loanAccounts: getListOfLoanAccounts(categorisedNotificationsUnRead)
            )
        );
      }
    }
    return userNotifications;
  }*/

  String? getReadableDateTime(DateTime? dateTime) {
    bool isItSameDay = DateTimeHelper.isSameDay(
        DateTimeHelper.dayOfToday(), dateTime ?? DateTime.now());

    if (isItSameDay) {
      return DateFormat('HH:mm').format(dateTime ?? DateTime.now());
    }
    return DateFormat('dd mmm, HH:mm').format(dateTime ?? DateTime.now());
  }

  String? getReadableTitle(String? category) {
    switch (category) {
      case "allocationuser":
        return "New cases have been allocated to you";

      case "ccreferred":
        return "Call Center has referred cases to you.";
    }
    return null;
  }

  String? getReadbleContent(String? category, int count) {
    switch (category) {
      case "allocationuser":
        return "$count new cases have been allocated to you";

      case "ccreferred":
        return "Call Center has referred  $count new cases to you that require your action.";
    }
    return null;
  }

  /*List<int> getNotificationIDs(List<NotificationsDB> filteredNotifications) {
    List<int> groupOfNotificationId = <int>[];
    for (var elementOne in filteredNotifications) {
      groupOfNotificationId.add(elementOne.notificationId);
    }
    return groupOfNotificationId;
  }*/

  /*@override
  bool markNotificationsAsRead(List<int> notificationIds) {
    try {
      List<NotificationsDB> notificationDB= fetchNotificationsByNotificationIds(notificationIds);
      List<NotificationsDB> modifiedNotificationDB = [];
      notificationDB.forEach((element) {
        modifiedNotificationDB.add(
          NotificationsDB(
            element.notificationId,
            notificationType: element.notificationType,
            accountNumber: element.accountNumber,
            notificationTime: element.notificationTime,
            isNotificationRead: true,
            notificationGroup: element.notificationGroup
          )
        );
      });
      realm.write(() {
        realm.addAll(modifiedNotificationDB, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }*/

  /*List<NotificationsDB> fetchNotificationsByNotificationIds(List<int> notificationIds) {
    var query = " ";
    for (var element in notificationIds){
      query += "'$element',";
    }
    if(query.endsWith(",")){
      query = query.substring(0, query.lastIndexOf(","));
    }
    var formedQuery = " notificationId in ($query)";

    if (query.trim().isNotEmpty) {
      return  realm.query<NotificationsDB>(formedQuery).toList();
    }
    return [];
  }

  List<String>? getListOfLoanAccounts(List<NotificationsDB> categorisedNotifications) {
   return categorisedNotifications.map((e) => e.accountNumber ?? "").toList();
  }*/

  @override
  bool saveGroupNotifications(List<NotificationsDB> notifications) {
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

  /*@override
  Future<bool> markNotificationsAsRead(String notificationId) async {
    NotificationsDB? event = realm.find<NotificationsDB>(notificationId);
    try {
      await realm.writeAsync(() {
        event?.isNotificationRead = true;
      });
      return true;
    } catch (err) {
      return false;
    }
  }*/

  Iterable<NotificationEntity> userNotificationList(
      List<NotificationsDB> notificationDbData) {
    return notificationDbData.map((dbNotification) => NotificationEntity(
      notificationId: dbNotification.id,
      notificationType: dbNotification.notificationType,
      notificationTime:getReadableDateTime(dbNotification.notificationTime),
      loanAccounts: dbNotification.notifications.map((e) => e.loanAccountNumber).toList(),
      notificationTitle: getReadableTitle(dbNotification.notificationType),
      notificationContent: getReadbleContent(dbNotification.notificationType,dbNotification.notifications.length)
    ));
  }
}
