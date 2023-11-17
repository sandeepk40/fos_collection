part of "home_screen_bloc.dart";

@immutable
abstract class HomeScreenEvent extends Equatable {
  const HomeScreenEvent();
}


class onQuickLinkClick extends HomeScreenEvent {
  int index;
  onQuickLinkClick({required this.index});
  @override
  List<Object?> get props => [index];
}

class GetNetworkStatus extends HomeScreenEvent {
  final bool? isOffline;
  const GetNetworkStatus({this.isOffline});

  @override
  List<Object?> get props => [isOffline];
}