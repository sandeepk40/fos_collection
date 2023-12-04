part of "home_screen_bloc.dart";

@immutable
abstract class HomeScreenState extends Equatable {
  const HomeScreenState();

  @override
  List<Object> get props => [];
}

class HomeScreenInitialState extends HomeScreenState {}

class HomeScreenLoadingState extends HomeScreenState {}

class HomeScreenFailedState extends HomeScreenState {
  const HomeScreenFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}



class QuickUtilityPressed extends HomeScreenState {
  final int index;
  const QuickUtilityPressed({required this.index});

  @override
  List<Object> get props => [index];

}
class HomeScreenCompletedState extends HomeScreenState {
  final HomeScreenEntity homeScreenEntity;

  @override
  List<Object> get props => [HomeScreenEntity];

  const HomeScreenCompletedState({required this.homeScreenEntity});
}
