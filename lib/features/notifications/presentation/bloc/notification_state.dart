part of "notification_bloc.dart";

class NotificationState extends Equatable {
  NotificationState copyWith({
    final String? errorMessage,
    final Key? key,
    final bool? networkStatus,
    final bool? isNotificationItemClicked,
    NotificationEntity? selectedNotification,
    required List<NotificationEntity> notificationList,
    final bool? isOffline,
    final AccountDetailsEntity? accountDetailsEntity,
    final bool? redirectToLinkedLoan,
  }) {
    return NotificationState(
      key: key ?? this.key,
      networkStatus: networkStatus ?? this.networkStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      isOffline: isOffline ?? this.isOffline,
      isNotificationItemClicked:
          isNotificationItemClicked ?? this.isNotificationItemClicked,
      selectedNotification: selectedNotification ?? this.selectedNotification,
      notificationList: notificationList,
      accountDetailsEntity: accountDetailsEntity ?? this.accountDetailsEntity,
      redirectToLinkedLoan: redirectToLinkedLoan ?? this.redirectToLinkedLoan,
    );
  }

  final Key? key;
  final bool? networkStatus;
  final bool? isNotificationItemClicked;
  final String? errorMessage;
  final NotificationEntity? selectedNotification;
  final List<NotificationEntity> notificationList;
  final bool? isOffline;
  final AccountDetailsEntity? accountDetailsEntity;
  final bool? redirectToLinkedLoan;

  const NotificationState(
      {this.key,
      this.errorMessage,
      this.isOffline,
      this.networkStatus,
      this.isNotificationItemClicked,
      this.selectedNotification,
      required this.notificationList,
      this.accountDetailsEntity,
      this.redirectToLinkedLoan});

  @override
  List<Object?> get props => [
        key,
        notificationList,
        errorMessage,
        networkStatus,
        selectedNotification,
        isNotificationItemClicked,
        isOffline,
        redirectToLinkedLoan,
      ];
}
