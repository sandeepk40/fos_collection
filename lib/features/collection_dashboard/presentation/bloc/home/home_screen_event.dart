part of "home_screen_bloc.dart";

@immutable
abstract class HomeScreenEvent extends Equatable {
  const HomeScreenEvent();
}

class GetLandingCollectionsEvent extends HomeScreenEvent {
  const GetLandingCollectionsEvent();

  @override
  List<Object?> get props => [];
}

class HomeSearchIconTapEvent extends HomeScreenEvent {
  const HomeSearchIconTapEvent();
  @override
  List<Object?> get props => [];
}

class SearchScreenSearchIconTapEvent extends HomeScreenEvent {
  final String? searchText;
  const SearchScreenSearchIconTapEvent({this.searchText});
  @override
  List<Object?> get props => [searchText];
}

class UpdateNotificationCountEvent extends HomeScreenEvent {
  final int? notificationCount;
  const UpdateNotificationCountEvent({this.notificationCount});
  @override
  List<Object?> get props => [notificationCount];
}

class XOXOUrlLaunchTapEvent extends HomeScreenEvent {
  final String? url;
  const XOXOUrlLaunchTapEvent({this.url});
  @override
  List<Object?> get props => [];
}

class CollectionsRefreshEvent extends HomeScreenEvent {
  const CollectionsRefreshEvent();

  @override
  List<Object?> get props => [];
}

class CollectionsRefreshStatusEvent extends HomeScreenEvent {
  const CollectionsRefreshStatusEvent();
  @override
  List<Object?> get props => [];
}

class FetchDashboardDetails extends HomeScreenEvent {
  final UserInfoEntity? userInfoEntity;

  const FetchDashboardDetails({required this.userInfoEntity});

  @override
  List<Object?> get props => [userInfoEntity];
}

class CollectionInboundSyncStatusEvent extends HomeScreenEvent {
  final CollectionDashboardStatus? status;
  const CollectionInboundSyncStatusEvent({required this.status});

  @override
  List<Object?> get props => [status];
}

final class CheckForBroadCast extends HomeScreenEvent {
  @override
  List<Object?> get props => [];
}

final class SetBroadCastSeenEvent extends HomeScreenEvent {
  SetBroadCastSeenEvent();
  @override
  List<Object?> get props => [];
}

final class FetchUserAccessDBEvent extends HomeScreenEvent {
  FetchUserAccessDBEvent();
  @override
  List<Object?> get props => [];
}
