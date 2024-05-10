part of "notification_bloc.dart";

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
  final String notificationId;
  const UpdateReadStatus({required this.notificationId});

  @override
  List<Object?> get props => [notificationId];
}

class GetAccountDetails extends NotificationEvent {
  final String hpaNo;
  const GetAccountDetails({required this.hpaNo});

  @override
  List<Object?> get props => [hpaNo];
}
