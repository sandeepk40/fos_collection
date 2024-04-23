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
  TicketDetailResponseModel? ticketDetailModel;
  final TicketDetailStateStatus? status;
  bool? isSubmitEnable;
  String? showMessage;

  GetUserTicketDataState({
    this.showMessage,
    this.ticketDetailModel,
    this.isSubmitEnable,
    this.status = TicketDetailStateStatus.none,
  });

  GetUserTicketDataState copyWith(
      {TicketDetailStateStatus? status,
      TicketDetailResponseModel? ticketDetailModel,
      String? showMessage,
      bool? isSubmitEnable}) {
    return GetUserTicketDataState(
        showMessage: this.showMessage ?? showMessage,
        ticketDetailModel: ticketDetailModel,
        isSubmitEnable: this.isSubmitEnable ?? isSubmitEnable,
        status: status ?? this.status);
  }

  @override
  List<Object?> get props =>
      <Object?>[ticketDetailModel, isSubmitEnable, showMessage];
}
