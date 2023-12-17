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
  final Key state_key;
  const HelpDescLoadedState({required this.data,required this.state_key});
  @override
  List<Object> get props => [data,state_key];
}
