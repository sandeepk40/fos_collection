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
  final String? searchText;
  const HomeSearchIconTapEvent({this.searchText});
  @override
  List<Object?> get props => [searchText];
}

