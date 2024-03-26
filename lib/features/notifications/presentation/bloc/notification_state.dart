part of "notification_bloc.dart";

class NotificationState extends Equatable {
  NotificationState copyWith({
    final String? errorMessage,
    final Key? key,
    final bool? networkStatus,
    final bool? isNotificationItemClicked,
    NotificationEntity? selectedNotification,
    required List<NotificationEntity> notificationList,
  }) {
    return NotificationState(
        key: key ?? this.key,
        networkStatus: networkStatus ?? this.networkStatus,
        errorMessage: errorMessage ?? this.errorMessage,
        isNotificationItemClicked:
            isNotificationItemClicked ?? this.isNotificationItemClicked,
        selectedNotification: selectedNotification ?? this.selectedNotification,
        notificationList: notificationList);
  }

  final Key? key;
  final bool? networkStatus;
  final bool? isNotificationItemClicked;
  final String? errorMessage;
  final NotificationEntity? selectedNotification;
  final List<NotificationEntity> notificationList;

  const NotificationState(
      {this.key,
      this.errorMessage,
      this.networkStatus,
      this.isNotificationItemClicked,
      this.selectedNotification,
      required this.notificationList});

  @override
  List<Object?> get props => [
        key,
        notificationList,
        errorMessage,
        networkStatus,
        selectedNotification,
        isNotificationItemClicked
      ];
}
