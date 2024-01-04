
import "package:network/repository/models/result.dart";

import "../../../../../network/network_service.dart";
import "package:network/utils/connectivity_info.dart";

import "../../domain/entities/notification_entity.dart";
import "../../domain/repositories/notifications_repository.dart";
import "../datasource/local/notifications_db_datasourse.dart";
import "../datasource/remote/notifications_api.dart";


class NotificationsRepositoryImpl extends NotificationsRepository {
  final NetworkConnectivityInfo networkInfo;
  final NotificationsDbDataSource notificationsDbDataSource;
  late NotificationsApi _notificationsApi;

  NotificationsRepositoryImpl(
      {required this.networkInfo,
        required this.notificationsDbDataSource,
        NotificationsApi? notificationsApi}) {
    _notificationsApi = notificationsApi ?? NotificationsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<NotificationEntity>> fetchNotifications() {
    // TODO: implement fetchNotifications
    throw UnimplementedError();
  }


}
