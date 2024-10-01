part of "helpdesk_ticket_bloc.dart";

sealed class HelpdeskTicketEvent extends Equatable {
  const HelpdeskTicketEvent();

  @override
  List<Object> get props => [];
}

final class GetUserTicketEvent extends HelpdeskTicketEvent {}
