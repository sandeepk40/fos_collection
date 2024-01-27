part of "helpdesk_create_ticket_bloc.dart";

enum HelpDeskCreateTicketStatus {
  success,
  popScreen,
  loading,
  failure,
  none,
}

class HelpDeskLoadedState extends Equatable {
  HelpDeskLoadedState copyWith({
    final HelpDeskCreateTicketStatus? status,
    final RaiseATicketData? data,
    final Key? state_key,
    RecordPtpAlert? alert,
  }) {
    return HelpDeskLoadedState(
      state_key: state_key ?? this.state_key,
      data: data ?? this.data,
      status: status ?? this.status,
      alert: alert?.copyWith() ?? null,
    );
  }

  final RaiseATicketData? data;
  final HelpDeskCreateTicketStatus? status;
  final Key? state_key;
  final RecordPtpAlert? alert;
  const HelpDeskLoadedState(
      {this.data, this.state_key, this.status, this.alert});
  @override
  List<Object?> get props => [data, state_key, status];
}
