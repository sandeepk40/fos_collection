part of "helpdesc_bloc.dart";

@immutable
abstract class HelpDescState extends Equatable {
  const HelpDescState();

  @override
  List<Object> get props => [];
}

class HelpDescInitialState extends HelpDescState {}

class HelpDescLoadedState extends HelpDescState {
  final RaiseATicketData data;
  const HelpDescLoadedState({required this.data});
  @override
  List<Object> get props => [data];
}
