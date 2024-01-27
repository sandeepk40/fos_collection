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
    RecordPtpAlert? recordPtpMomAlert,
  }) {
    return HelpDeskLoadedState(
      state_key: state_key ?? this.state_key,
      data: data ?? this.data,
      status: status ?? this.status,
      recordPtpMomAlert: recordPtpMomAlert?.copyWith() ?? null,
    );
  }

  final RaiseATicketData? data;
  final HelpDeskCreateTicketStatus? status;
  final Key? state_key;
  final RecordPtpAlert? recordPtpMomAlert;
  const HelpDeskLoadedState(
      {this.data, this.state_key, this.status, this.recordPtpMomAlert});
  @override
  List<Object?> get props => [data, state_key, status];
}
