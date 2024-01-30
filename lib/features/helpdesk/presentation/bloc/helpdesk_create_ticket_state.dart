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
    bool? isShowLoader,
    bool? isReset,
  }) {
    return HelpDeskLoadedState(
      state_key: state_key ?? this.state_key,
      data: data ?? this.data,
      status: status ?? this.status,
      alert: alert?.copyWith() ?? null,
      isShowLoader: isShowLoader ?? this.isShowLoader,
      isReset: isReset ?? this.isReset,
    );
  }

  final RaiseATicketData? data;
  final HelpDeskCreateTicketStatus? status;
  final Key? state_key;
  final RecordPtpAlert? alert;
  final bool? isShowLoader;
  final bool? isReset;
  const HelpDeskLoadedState(
      {this.data,
      this.state_key,
      this.status,
      this.alert,
      this.isShowLoader,
      this.isReset = false});
  @override
  List<Object?> get props => [data, state_key, status, isShowLoader, isReset];
}
