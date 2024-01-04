import "package:realm/realm.dart";

part "notifications_db.g.dart";

@RealmModel()
class _NotificationsDB {
  @PrimaryKey()
  late int notificationId;
  late String? notificationType;
  late String? accountNumber;
  late DateTime? notificationTime;
  late bool? isNotificationRead;
  late String? notificationGroup;
}
