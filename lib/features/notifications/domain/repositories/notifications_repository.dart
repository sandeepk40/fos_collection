
import "package:network/repository/models/result.dart";

import "../../data/model/notifications_db.dart";
import "../entities/notification_entity.dart";


abstract class NotificationsRepository {
  Future<Result<List<NotificationEntity>>> fetchNotifications();
}