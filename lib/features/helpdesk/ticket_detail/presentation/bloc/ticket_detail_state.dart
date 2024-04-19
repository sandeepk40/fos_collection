part of "ticket_detail_bloc.dart";

@immutable
abstract class TicketDetailState extends Equatable {
  const TicketDetailState();

  @override
  List<Object?> get props => <Object?>[];
}

enum TicketDetailStateStatus {
  initial,
  success,
  loading,
  noDataFound,
  failure,
  none,
  showSubmitbutton
}

// ignore: must_be_immutable
class GetUserTicketDataState extends TicketDetailState {
  TicketDetailResponseModel? ticketDetailResponseModel;
  final TicketDetailStateStatus? status;
  bool? isSubmitEnable;
  String? showMessage;

  GetUserTicketDataState({
    this.showMessage,
    this.ticketDetailResponseModel,
    this.isSubmitEnable,
    this.status = TicketDetailStateStatus.none,
  });

  GetUserTicketDataState copyWith(
      {TicketDetailStateStatus? status,
      TicketDetailResponseModel? ticketDetailResponseModel,
      String? showMessage,
      bool? isSubmitEnable}) {
    return GetUserTicketDataState(
        showMessage: this.showMessage ?? showMessage,
        ticketDetailResponseModel: ticketDetailResponseModel,
        isSubmitEnable: this.isSubmitEnable ?? isSubmitEnable,
        status: status ?? this.status);
  }

  @override
  List<Object?> get props => <Object?>[
        ticketDetailResponseModel,
        isSubmitEnable,
        ticketDetailResponseModel,
        showMessage
      ];
}
