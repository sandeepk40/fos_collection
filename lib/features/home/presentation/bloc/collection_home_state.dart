part of "collection_home_bloc.dart";

abstract class CollectionHomeState extends Equatable {
  const CollectionHomeState();
}

class CollectionHomeInitial extends CollectionHomeState {
  @override
  List<Object> get props => [];

}

class CollectionHomeLoadingState extends CollectionHomeState {
  @override
  List<Object> get props => [];
}

class CollectionHomeLoadedState extends CollectionHomeState {
  @override
  List<Object> get props => [];
}

class CollectionHomeFailureState extends CollectionHomeState {
  final String? error;
  const CollectionHomeFailureState(this.error);
  @override
  List<Object> get props => [];
}