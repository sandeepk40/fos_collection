import "package:realm/realm.dart";

part "notifications_db.g.dart";


@RealmModel()
class _NotificationsDB {
  @PrimaryKey()
  late String id;
  late String? notificationType;
  late List<_NotificationDetailDB> notifications;
  late DateTime? notificationTime;
  late bool? isNotificationRead;
}

@RealmModel()
class _NotificationDetailDB {
  @PrimaryKey()
  late int notificationId;
  late String loanAccountNumber;
  late DateTime? notificationTime;
}
