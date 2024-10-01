part of "notification_bloc.dart";

sealed class NotificationEvent extends Equatable {
  const NotificationEvent();
}

final class GetInitialValues extends NotificationEvent {
  GetInitialValues();

  @override
  List<Object?> get props => [];
}

final class UpdateReadStatus extends NotificationEvent {
  final String notificationId;
  const UpdateReadStatus({required this.notificationId});

  @override
  List<Object?> get props => [notificationId];
}

final class GetAccountDetails extends NotificationEvent {
  final String hpaNo;
  const GetAccountDetails({required this.hpaNo});

  @override
  List<Object?> get props => [hpaNo];
}
