import "dart:collection";

import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";
import "package:realm/realm.dart";

import "../../../../../network/network_service.dart";
import "package:network/utils/connectivity_info.dart";

import "../../domain/entities/notification_entity.dart";
import "../../domain/repositories/notifications_repository.dart";
import "../datasource/local/notifications_db_datasourse.dart";
import "../datasource/remote/notifications_api.dart";
import "../model/notifications_db.dart";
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
          List<NotificationsDB> notifications = transformNotifications(response.notificationData ?? []);
          notificationsDbDataSource.deleteOldNotifications();
          notificationsDbDataSource.saveGroupNotifications(notifications);
          return Result.success(notificationsDbDataSource.fetchReceivedNotifications());
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<NotificationsDB> transformNotifications(List<NotificationsData> receivedNotifications){
    List<NotificationsDB> notificationDBDataList = [];
    List<String?>? notificationCategories = receivedNotifications.map((notification) => notification.notificationsType).toSet().toList();
    if (notificationCategories.isNotEmpty){
      HashMap<String, List<NotificationsListData>> map = HashMap();
      for (var element in notificationCategories) {
         if(element?.isNotEmpty == true){
           List<NotificationsData> categorisedNotifications = receivedNotifications.where((notification) => notification.notificationsType == element).toList();
           List<NotificationsListData> categorisedClubbedNotification = [];
           for (var element in categorisedNotifications) {
             element.notificationsListData?.forEach((element) {
               categorisedClubbedNotification.add(element);
             });
           }
           map[element!] = categorisedClubbedNotification;
         }
      }

      for(var key in map.keys) {
        var element = map[key];
        if(element != null){
          notificationDBDataList.add(
              NotificationsDB(
                  ObjectId().toString(),
                  notificationType:key,
                  notificationTime: getMostUpdatedNotificationTime(element),
                  isNotificationRead: false,
                  notifications: getLoanAccounts(element)
              )
          );
        }
      }
    }
    return notificationDBDataList;
  }

  int? getMostUpdatedNotificationTime(List<NotificationsListData> notificationsData) {
      return  notificationsData?.first?.notificationDateEpoch;
  }

  Iterable<NotificationDetailDB> getLoanAccounts(List<NotificationsListData> notificationsData) {
   return notificationsData.map((data) => NotificationDetailDB(
       data.notificationId ?? -1,
       data.loanAccountNumber ?? "",
       notificationTime: data.notificationDateEpoch
   ));
  }
}
