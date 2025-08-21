import "package:network/repository/models/result.dart";
import "../../../../../network/network_service.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../domain/entities/notification_entity.dart";
import "../../domain/repositories/notifications_repository.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "../datasource/remote/notifications_api.dart";
import "package:database/collection/notifications/tables/collections_notifications_db.dart";
import "../model/notification_db_mapper.dart";
import "../model/notification_entity_mapper.dart";
import "../model/notifications_response_model.dart";

class NotificationsRepositoryImpl extends NotificationsRepository {
  final NotificationsDbDataSource notificationsDbDataSource;
  late NetworkConnectivityInfo networkConnectivityInfo;
  late NotificationsApi _notificationsApi;

  NotificationsRepositoryImpl({
    required this.notificationsDbDataSource,
    NotificationsApi? notificationsApi,
    NetworkConnectivityInfo? networkConnectivityInfo,
  }) {
    _notificationsApi =
        notificationsApi ?? NotificationsApi(CollectionNetworkClient().dio);
    this.networkConnectivityInfo =
        networkConnectivityInfo ?? NetworkConnectivityInfo();
  }

  Future<Result<List<NotificationEntity>>> fetchNotifications() async {
    try {
      NotificationsResponseModel response =
          await _notificationsApi.fetchNotifications();

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<NotificationsListData> assignedTaskNotifications = [];
          checkAndRemoveAssignedTask(
              response: response,
              assignedTaskNotifications: assignedTaskNotifications);

          List<CollectionsNotificationsDB> notifications =
              _transformNotifications(response.notificationData ?? []);

          DateTime lastNDays = _getNDaysBefore(kNotificationThresholdPeriod);
          notificationsDbDataSource.deleteOldNotifications(lastNDays);

          List<int> notificationIDs = notifications
              .map((element) => element.notificationId ?? 0)
              .toList();
          //delete duplicate notifications for REJECTED_PIS_FOR_ABM_AND_ACM and RECEIPT_WITH_ERROR_FOR_ABM_AND_ACM
          if (notificationIDs.isNotEmpty) {
            for (var notification in notifications) {
              if (notification.notificationType ==
                      kReceiptWithErrorAbmAcmNotificationType ||
                  notification.notificationType ==
                      kRejectedPisForAbmAcmNotificationType ||
                  notification.notificationType == kNACHNotificationType ||
                  notification.notificationType ==
                      kFocuCustomerNotificationType ||
                  notification.notificationType == kFESRVisitNotificationType ||
                  notification.notificationType ==
                      kABMACMSRVisitNotificationType ||
                  notification.notificationType ==
                      kSuperVisorVisitNotificationType) {
                await notificationsDbDataSource.deleteDuplicateNotifications(
                    notification.notificationId ??
                        0); //notification ID should be unique
              }
            }
          }
          notificationsDbDataSource.saveGroupNotifications(notifications);
          DateTime nDaysBeforeDate =
              _getNDaysBefore(kNotificationThresholdPeriod);
          List<CollectionsNotificationsDB> notificationDBList =
              notificationsDbDataSource
                  .fetchReceivedNotifications(nDaysBeforeDate);
          attachAssignTaskNotification(
              notificationDBList: notificationDBList,
              assignedTaskNotifications: assignedTaskNotifications);
          sortNotificationByDate(notificationDBList: notificationDBList);
          return Result.success(_userNotificationList(notificationDBList));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<List<NotificationEntity>>> fetchStoredUserNotification() async {
    bool isNetworkConnected =
        await networkConnectivityInfo.isInternetAvailable();
    int notificationDays = kNotificationThresholdPeriod;
    if (!isNetworkConnected) {
      notificationDays = kNotificationThresholdPeriodOffline;
      DateTime nDaysBeforeDate = _getNDaysBefore(notificationDays);
      var notificationDBList =
          notificationsDbDataSource.fetchReceivedNotifications(nDaysBeforeDate);
      return Result.success(_userNotificationList(notificationDBList));
    } else {
      return fetchNotifications();
    }
  }

  void sortNotificationByDate(
      {required List<CollectionsNotificationsDB> notificationDBList}) {
    notificationDBList.sort((b, a) =>
        a.notificationTime?.compareTo(b.notificationTime ?? DateTime.now()) ??
        0);
  }

  void attachAssignTaskNotification(
      {required List<CollectionsNotificationsDB> notificationDBList,
      required List<NotificationsListData> assignedTaskNotifications}) {
    if (assignedTaskNotifications.isNotEmpty) {
      for (NotificationsListData value in assignedTaskNotifications) {
        notificationDBList.add(CollectionsNotificationsDB(
          value.applicationId ?? "",
          notificationType: kAssignTask,
          notificationTitle: value.notificationtitle,
          notificationSubtype: value.notificationSubtype,
          notificationTime: value.notificationDateTime,
        ));
      }
    }
  }

  //to avoid storing into localdb
  void checkAndRemoveAssignedTask(
      {required NotificationsResponseModel response,
      required List<NotificationsListData> assignedTaskNotifications}) {
    for (NotificationsData value in response.notificationData ?? []) {
      if (value.notificationsType == kAssignTask) {
        if (value.notificationsListData?.isNotEmpty == true) {
          assignedTaskNotifications.addAll(value.notificationsListData ?? []);
        }
      }
    }

    response.notificationData?.removeWhere((value) =>
        value.notificationsType == kAssignTask &&
        value.notificationsListData?.isNotEmpty == true);
  }

  List<CollectionsNotificationsDB> _transformNotifications(
      List<NotificationsData> receivedNotifications) {
    return NotificationDbMapper().transformNotifications(receivedNotifications);
  }

  List<NotificationEntity> _userNotificationList(
      List<CollectionsNotificationsDB> notificationDbData) {
    return NotificationEntityMapper.userNotificationList(notificationDbData);
  }

  DateTime _getNDaysBefore(int daysBackwardCount) {
    DateTime now = DateTime.now();
    DateTime nDaysFromNow = now.subtract(Duration(days: daysBackwardCount));
    return DateTime(nDaysFromNow.year, nDaysFromNow.month, nDaysFromNow.day);
  }

  @override
  Future<int?> getUnReadNotificationCount() async {
    bool isNetworkConnected =
        await networkConnectivityInfo.isInternetAvailable();
    int notificationDays = kNotificationThresholdPeriod;
    if (!isNetworkConnected) {
      notificationDays = kNotificationThresholdPeriodOffline;
    }
    DateTime fromDateTime = _getNDaysBefore(notificationDays);
    return notificationsDbDataSource.getUnReadNotificationCount(fromDateTime);
  }
}
