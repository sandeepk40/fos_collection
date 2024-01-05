import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";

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
  List<NotificationEntity> notificationList = [];
  int count =0;

  NotificationBloc({NotificationsRepository? notificationsRepository})
      : super(NotificationState(notificationList: [])) {
    repository = notificationsRepository ??
        NotificationsRepositoryImpl(
            notificationsApi: NotificationsApi(CollectionNetworkClient().dio));
    on<GetInitialValues>(_getInitialValues);
  }

  Future<void> _getInitialValues(
      GetInitialValues event, Emitter<NotificationState> emit) async {
    await _addDummyDataForNotification();
    count++;
    emit(state.copyWith(notificationList: notificationList,state_key: ValueKey(count)));
  }

  Future<void> _addDummyDataForNotification() async {
    var value = NotificationEntity(
        isNotificationReadByUser: false,
        notificationContent: "5"+kNewAllocatedAccountCaseNotificationBody,
        notificationType: kCCReferedNotificationType,
        notificationTitle: kNewAllocatedAccountCaseNotificationHeader);
    notificationList.add(value);
    value = NotificationEntity(
        isNotificationReadByUser: true,
        notificationContent: "2"+kNewAllocatedAccountCaseNotificationBody,
        notificationType: kAllocatedAccountsNotificationType,
        notificationTitle: kNewAllocatedAccountCaseNotificationHeader);
    notificationList.add(value);
  }
}
