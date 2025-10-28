import "package:equatable/equatable.dart";

abstract class SmeHomeScreenEvent extends Equatable {
  const SmeHomeScreenEvent();
}

class GetLandingSmeCollectionsEvent extends SmeHomeScreenEvent {
  const GetLandingSmeCollectionsEvent();

  @override
  List<Object?> get props => [];
}
