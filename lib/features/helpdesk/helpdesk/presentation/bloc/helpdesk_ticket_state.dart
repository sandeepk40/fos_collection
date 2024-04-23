part of "helpdesk_ticket_bloc.dart";

@immutable
abstract class HelpdeskTicketState extends Equatable {
  const HelpdeskTicketState();

  @override
  List<Object?> get props => <Object?>[];
}

enum HelpdeskTicketStateStatus {
  initial,
  success,
  loading,
  noDataFound,
  failure,
  none,
}

// ignore: must_be_immutable
class GetUserTicketDataState extends HelpdeskTicketState {
  List<HelpdeskTicketData>? listHelpdeskTicketOpen;
  List<HelpdeskTicketData>? listHelpdeskTicketResolved;
  final HelpdeskTicketStateStatus status;

  GetUserTicketDataState({
    this.listHelpdeskTicketOpen,
    this.listHelpdeskTicketResolved,
    this.status = HelpdeskTicketStateStatus.none,
  });

  GetUserTicketDataState copyWith(
      {HelpdeskTicketStateStatus? status,
      List<HelpdeskTicketData>? listHelpdeskTicketOpen,
      List<HelpdeskTicketData>? listHelpdeskTicketResolved}) {
    return GetUserTicketDataState(
        status: status ?? this.status,
        listHelpdeskTicketOpen:
            listHelpdeskTicketOpen ?? listHelpdeskTicketOpen,
        listHelpdeskTicketResolved:
            listHelpdeskTicketResolved ?? listHelpdeskTicketResolved);
  }

  @override
  List<Object?> get props =>
      <Object?>[status, listHelpdeskTicketOpen, listHelpdeskTicketResolved];
}
