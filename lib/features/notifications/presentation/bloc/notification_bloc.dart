import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../data/datasource/local/notifications_db_datasourse.dart";
import "../../data/datasource/remote/notifications_api.dart";
import "../../data/repository_impl/notifications_repository_impl.dart";
import "../../domain/entities/notification_entity.dart";
import "../../domain/repositories/notifications_repository.dart";

part 'notification_event.dart';

part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  late NotificationsRepository repository;
  late NetworkConnectivityInfo networkConnectivityInfo;
  List<NotificationEntity> notificationList = [];
  int count =0;

  NotificationBloc({NotificationsRepository? notificationsRepository})
      : super(NotificationState(notificationList: [])) {
    repository = notificationsRepository ?? NotificationsRepositoryImpl(notificationsApi: NotificationsApi(CollectionNetworkClient().dio), notificationsDbDataSource: NotificationsDbDataSourceImpl());
    networkConnectivityInfo = NetworkConnectivityInfo();
    on<GetInitialValues>(_getInitialValues);
    on<UpdateReadStatus>(_updateReadStatus);
  }

  Future<void> _getInitialValues(
      GetInitialValues event, Emitter<NotificationState> emit) async {
    await _fetchUserNotification();
    count++;
    emit(state.copyWith(notificationList: notificationList,errorMessage : notificationList.isEmpty ? kNoNotificationMessage : "",isNotificationItemClicked: false,state_key: ValueKey(count), networkStatus: await networkConnectivityInfo.isConnected()));
  }

  Future<void> _updateReadStatus(
      UpdateReadStatus event, Emitter<NotificationState> emit) async {
    await _updateStatusOfNotification(event.notificationId);
    notificationList.firstWhere((element) => element.notificationId == event.notificationId).isNotificationReadByUser = true;
    count++;
    emit(state.copyWith(notificationList: notificationList,isNotificationItemClicked: true, selectedNotification: notificationList.firstWhere((element) => element.notificationId == event.notificationId), state_key: ValueKey(count),networkStatus: await networkConnectivityInfo.isConnected()));
  }

  Future<void> _fetchUserNotification() async {
    var notificationSource = NotificationsDbDataSourceImpl();
    bool isNetworkConnected =await networkConnectivityInfo.isConnected();
    int notificationDays = kNotificationThresholdPeriod;
    if(!isNetworkConnected){
      notificationDays = kNotificationThresholdPeriodOffline;
    }
    notificationList= notificationSource.fetchReceivedNotifications(notificationDays);
  }

  Future<void> _updateStatusOfNotification(String notificationId) async {
    var notificationSource = NotificationsDbDataSourceImpl();
    notificationSource.markNotificationsAsRead(notificationId);
  }
}
