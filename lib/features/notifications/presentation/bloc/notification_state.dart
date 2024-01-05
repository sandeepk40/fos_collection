part of 'notification_bloc.dart';


class NotificationState extends Equatable {
  NotificationState copyWith({
    final String? errorMessage,
    final Key? state_key,
    required List<NotificationEntity> notificationList,
  }) {
    return NotificationState(
        state_key: state_key ?? this.state_key,
        notificationList:
        notificationList ?? this.notificationList);
  }

  final Key? state_key;
  final String? errorMessage;
  final List<NotificationEntity> notificationList;

  const NotificationState(
      { this.state_key,
        this.errorMessage,
       required this.notificationList});

  @override
  List<Object?> get props =>
      [ state_key, notificationList];
}