part of 'hpa_search_bloc.dart';

@immutable
abstract class HpaSearchEvent {}

class HpaNumberSearchEvent extends HpaSearchEvent {
  final HpaSearchRequesttEntity? hpaSearchRequesttEntity;

  HpaNumberSearchEvent({this.hpaSearchRequesttEntity});

  @override
  List<Object?> get props => [hpaSearchRequesttEntity];
}
