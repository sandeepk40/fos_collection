
import "package:network/repository/models/result.dart";

import "../../data/model/notifications_db.dart";


abstract class NotificationsRepository {
  Future<Result<List<NotificationsDB>>> fetchNotifications();
}