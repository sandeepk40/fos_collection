import "dart:collection";

import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";
import "package:realm/realm.dart";

import "../../../../../network/network_service.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../domain/entities/notification_entity.dart";
import "../../domain/repositories/notifications_repository.dart";
import "../datasource/local/notifications_db_datasourse.dart";
import "../datasource/remote/notifications_api.dart";
import "../model/collections_notifications_db.dart";
import "../model/notification_db_mapper.dart";
import "../model/notifications_response_model.dart";

class NotificationsRepositoryImpl extends NotificationsRepository {
  final NotificationsDbDataSource notificationsDbDataSource;
  late NotificationsApi _notificationsApi;

  NotificationsRepositoryImpl(
      {
      required this.notificationsDbDataSource,
      NotificationsApi? notificationsApi}) {
    _notificationsApi =
        notificationsApi ?? NotificationsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<List<NotificationEntity>>> fetchNotifications() async {
    try {
      NotificationsResponseModel response = await _notificationsApi.fetchNotifications();

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<CollectionsNotificationsDB> notifications = _transformNotifications(response.notificationData ?? []);
          notificationsDbDataSource.deleteOldNotifications();
          notificationsDbDataSource.saveGroupNotifications(notifications);
          return Result.success(notificationsDbDataSource.fetchReceivedNotifications(kNotificationThresholdPeriod));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<CollectionsNotificationsDB> _transformNotifications(List<NotificationsData> receivedNotifications){
    return NotificationDbMapper().transformNotifications(receivedNotifications);
  }
}
