part of "home_screen_bloc.dart";

enum HomeScreenStatus {
  initial,
  success,
  loading,
  searchLoading,
  searchStarted,
  updateNotificationCount,
  failure,
  urlRedirectFailure,
  landingPageDataLoaded,
  enabledDaemonApp,
  none,
}

abstract class HomeScreenState extends Equatable {
  const HomeScreenState();

  @override
  List<Object?> get props => <Object?>[];
}

class HomeScreenCompletedState extends HomeScreenState {
  const HomeScreenCompletedState(
      {this.listAccounts = const [],
      this.searchText = "",
      this.isSearched = false,
      this.userInfoEntity,
      this.errorMessage = "",
      this.isNetworkStatus = false,
      this.notificationCount = 0,
      this.status = HomeScreenStatus.none,
      this.stateCounter = 0,
      this.homeScreenEntity,
      this.showLoader = true,
      this.showWidgetLoader,
      this.enableDaemonApp = false,
      this.demonAppVersion = 0});

  final List<AllocatedAccountEntity> listAccounts;
  final HomeScreenEntity? homeScreenEntity;
  final bool isSearched;
  final String searchText;
  final UserInfoEntity? userInfoEntity;
  final String errorMessage;
  final HomeScreenStatus status;
  final bool isNetworkStatus;
  final int? notificationCount;
  final int? stateCounter;
  final bool showLoader;
  final bool? showWidgetLoader;
  final bool enableDaemonApp;
  final int? demonAppVersion;

  HomeScreenCompletedState copyWith(
      {List<AllocatedAccountEntity>? listAccounts,
      bool? isSearched,
      String? searchText,
      UserInfoEntity? userInfoEntity,
      int? notificationCount,
      String? errorMessage,
      bool? isNetworkStatus,
      HomeScreenStatus? status,
      HomeScreenEntity? homeScreenEntity,
      int? stateCounter,
      bool? showLoader,
      bool? showWidgetLoader,
      bool? enableDaemonApp,
      int? demonAppVersion}) {
    return HomeScreenCompletedState(
        homeScreenEntity: homeScreenEntity ?? this.homeScreenEntity,
        listAccounts: listAccounts ?? this.listAccounts,
        isSearched: isSearched ?? this.isSearched,
        searchText: searchText ?? this.searchText,
        userInfoEntity: userInfoEntity ?? this.userInfoEntity,
        notificationCount: notificationCount ?? this.notificationCount,
        errorMessage: errorMessage ?? this.errorMessage,
        isNetworkStatus: isNetworkStatus ?? this.isNetworkStatus,
        status: status ?? this.status,
        stateCounter: stateCounter ?? this.stateCounter,
        showLoader: showLoader ?? this.showLoader,
        showWidgetLoader: showWidgetLoader ?? this.showWidgetLoader,
        enableDaemonApp: enableDaemonApp ?? this.enableDaemonApp,
        demonAppVersion: demonAppVersion ?? this.demonAppVersion);
  }

  @override
  List<Object?> get props => <Object?>[
        listAccounts,
        isSearched,
        searchText,
        userInfoEntity,
        stateCounter,
        homeScreenEntity,
        notificationCount,
        errorMessage,
        status,
        isNetworkStatus,
        showLoader,
        showWidgetLoader,
        enableDaemonApp,
        demonAppVersion
      ];
}
