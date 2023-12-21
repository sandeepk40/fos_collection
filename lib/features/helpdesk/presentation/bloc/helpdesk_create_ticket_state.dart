part of "helpdesk_create_ticket_bloc.dart";


enum HelpDeskCreateTicketStatus {
  success,
  popScreen,
  none,
}

@immutable
abstract class HelpDeskState extends Equatable {
  const HelpDeskState();

  @override
  List<Object> get props => [];
}

class HelpDeskInitialState extends HelpDeskState {
  const HelpDeskInitialState();
  @override
  List<Object> get props => [];
}

class HelpDeskLoadedState extends HelpDeskState {
  final RaiseATicketData data;
  final HelpDeskCreateTicketStatus status;
  final Key state_key;
  const HelpDeskLoadedState({required this.data,required this.state_key,required this.status});
  @override
  List<Object> get props => [data,state_key,status];
}
