import "package:network/repository/models/result.dart";
import "../entities/notification_entity.dart";

abstract class NotificationsRepository {
  Future<Result<List<NotificationEntity>>> fetchStoredUserNotification();
  Future<int?> getUnReadNotificationCount();
}
