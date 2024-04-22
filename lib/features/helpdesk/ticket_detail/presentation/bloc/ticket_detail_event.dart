part of "ticket_detail_bloc.dart";

@immutable
abstract class TicketDetailEvent extends Equatable {}

class GetUserTicketDetailEvent extends TicketDetailEvent {
  final String ticketId;
  GetUserTicketDetailEvent({required this.ticketId});

  @override
  List<Object?> get props => [ticketId];
}

class UpdateTicketEvent extends TicketDetailEvent {
  final String? ticket;
  final String? description;
  final List<dynamic>? attachments;

  UpdateTicketEvent({this.description, this.ticket, this.attachments});
  @override
  List<Object?> get props => [description, attachments, ticket];
}
