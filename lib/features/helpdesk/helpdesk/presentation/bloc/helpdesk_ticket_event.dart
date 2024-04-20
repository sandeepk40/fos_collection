part of "helpdesk_ticket_bloc.dart";

@immutable
abstract class HelpdeskTicketEvent extends Equatable {
  const HelpdeskTicketEvent();

  @override
  List<Object> get props => [];
}

class GetUserTicketEvent extends HelpdeskTicketEvent {}
