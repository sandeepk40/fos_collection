part of 'collection_home_bloc.dart';

abstract class CollectionHomeEvent extends Equatable {
  const CollectionHomeEvent();
}

class StartAccountSyncEvent extends CollectionHomeEvent {
  const StartAccountSyncEvent();

  @override
  List<Object?> get props => [];
}
