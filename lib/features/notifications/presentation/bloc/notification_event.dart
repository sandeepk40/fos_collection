part of 'notification_bloc.dart';
@immutable
abstract class NotificationEvent extends Equatable {
  const NotificationEvent();
}


class GetInitialValues extends NotificationEvent {
  GetInitialValues();

  @override
  List<Object?> get props => [];
}
class UpdateReadStatus extends NotificationEvent {
  String notificationId;
  UpdateReadStatus(this.notificationId);

  @override
  List<Object?> get props => [notificationId];
}
