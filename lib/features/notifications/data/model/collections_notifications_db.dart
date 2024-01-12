import "package:realm/realm.dart";

part "collections_notifications_db.g.dart";

@RealmModel()
class _CollectionsNotificationsDB{
  @PrimaryKey()
  late String id;
  late String? notificationType;
  late List<String?> loanAccounts;
  late DateTime? notificationTime;
  late bool? isNotificationRead;
}
