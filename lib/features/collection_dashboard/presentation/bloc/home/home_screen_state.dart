part of "home_screen_bloc.dart";

enum HomeScreenStatus {
  initial,
  success,
  loading,
  searchLoading,
  searchStarted,
  failure,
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
      this.collectionsEntity,
      this.errorMessage = "",
      this.status = HomeScreenStatus.none});
  final List<AllocatedAccountEntity> listAccounts;
  final bool isSearched;
  final String searchText;
  final LandingCollectionsEntity? collectionsEntity;
  final String errorMessage;
  final HomeScreenStatus status;

  HomeScreenCompletedState copyWith(
      {List<AllocatedAccountEntity>? listAccounts,
      bool? isSearched,
      String? searchText,
      LandingCollectionsEntity? collectionsEntity,
      String? errorMessage,
      HomeScreenStatus? status}) {
    return HomeScreenCompletedState(
        listAccounts: listAccounts ?? this.listAccounts,
        isSearched: isSearched ?? this.isSearched,
        searchText: searchText ?? this.searchText,
        collectionsEntity: collectionsEntity ?? this.collectionsEntity,
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status);
  }

  @override
  List<Object?> get props => <Object?>[
        listAccounts,
        isSearched,
        searchText,
        collectionsEntity,
        errorMessage,
        status
      ];
}
