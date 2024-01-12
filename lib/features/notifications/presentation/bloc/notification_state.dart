part of 'notification_bloc.dart';


class NotificationState extends Equatable {
  NotificationState copyWith({
    final String? errorMessage,
    final Key? state_key,
    final bool? networkStatus,
    final bool? isNotificationItemClicked,
    NotificationEntity? selectedNotification,
    required List<NotificationEntity> notificationList,
  }) {
    return NotificationState(
        state_key: state_key ?? this.state_key,
        networkStatus: networkStatus ?? this.networkStatus,
        errorMessage: errorMessage??this.errorMessage,
        isNotificationItemClicked: isNotificationItemClicked ?? this.isNotificationItemClicked,
        selectedNotification: selectedNotification ?? this.selectedNotification,
        notificationList:
        notificationList ?? this.notificationList);
  }

  final Key? state_key;
  final bool? networkStatus;
  final bool? isNotificationItemClicked;
  final String? errorMessage;
  final NotificationEntity? selectedNotification;
  final List<NotificationEntity> notificationList;

  const NotificationState(
      { this.state_key,
        this.errorMessage,
        this.networkStatus,
        this.isNotificationItemClicked,
        this.selectedNotification,
       required this.notificationList});

  @override
  List<Object?> get props =>
      [ state_key, notificationList,errorMessage,networkStatus,selectedNotification,isNotificationItemClicked];
}