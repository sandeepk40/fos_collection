part of "notification_bloc.dart";

final class NotificationState extends Equatable {
  NotificationState copyWith(
      {final String? errorMessage,
      final Key? key,
      final bool? networkStatus,
      final bool? isNotificationItemClicked,
      NotificationEntity? selectedNotification,
      required List<NotificationEntity> notificationList,
      final bool? isOffline,
      final AccountDetailsEntity? accountDetailsEntity,
      final bool? redirectToLinkedLoan,
      bool? showLoader}) {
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
        showLoader: showLoader ?? this.showLoader);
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
  final bool showLoader;

  const NotificationState(
      {this.key,
      this.errorMessage,
      this.isOffline,
      this.networkStatus,
      this.isNotificationItemClicked,
      this.selectedNotification,
      required this.notificationList,
      this.accountDetailsEntity,
      this.redirectToLinkedLoan,
      this.showLoader = false});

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
        showLoader
      ];
}
