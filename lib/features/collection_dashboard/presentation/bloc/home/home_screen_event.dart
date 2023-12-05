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
class OnSearchIconTapEvent extends HomeScreenEvent {
  final String? searchText;
  const OnSearchIconTapEvent({this.searchText});
  @override
  List<Object?> get props => [searchText];
}

