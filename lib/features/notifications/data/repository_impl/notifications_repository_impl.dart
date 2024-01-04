import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";

import "../../../../../network/network_service.dart";
import "package:network/utils/connectivity_info.dart";

import "../../domain/entities/notification_entity.dart";
import "../../domain/repositories/notifications_repository.dart";
import "../datasource/local/notifications_db_datasourse.dart";
import "../datasource/remote/notifications_api.dart";
import "../model/notifications_db.dart";
import "../model/notifications_response_model.dart";

class NotificationsRepositoryImpl extends NotificationsRepository {
  final NetworkConnectivityInfo networkInfo;
  final NotificationsDbDataSource notificationsDbDataSource;
  late NotificationsApi _notificationsApi;

  NotificationsRepositoryImpl(
      {required this.networkInfo,
      required this.notificationsDbDataSource,
      NotificationsApi? notificationsApi}) {
    _notificationsApi =
        notificationsApi ?? NotificationsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<List<NotificationsDB>>> fetchNotifications() async {
    try {
      NotificationsResponseModel response = await _notificationsApi.fetchNotifications();

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<NotificationsDB> notifications = mapNotificationListEntity(response.notificationsCategory ?? []);
          notificationsDbDataSource.saveNotifications(notifications);
          return Result.success(notificationsDbDataSource.fetchNotifications());
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

}

List<NotificationsDB> mapNotificationListEntity(List<NotificationsCategory> notificationsCategories) {
  List<NotificationsDB> notificationEntities = [];
  for (var element in notificationsCategories) {
    Iterable<NotificationsDB>? notifications = element.notificationsListData?.map((e) =>

      NotificationsDB(
          e.notificationId ?? -1,
          notificationType: element.notificationsType,
          accountNumber:e.loanAccountNumber,
          notificationTime: e.notificationDateEpoch,
          isNotificationRead: false,
          notificationGroup: createNotificationGroup(e.notificationDateEpoch)
      )
    );
    if(notifications != null && notifications.isNotEmpty){
      notificationEntities.addAll(notifications);
    }
  }
  return notificationEntities;
}

String createNotificationGroup(DateTime? dateTime){
  if(dateTime != null ){
    return DateFormat('yyyyMMddhh').format(dateTime);
  }
  return "";
}
