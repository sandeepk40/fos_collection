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
  updateFail,
  failure,
  none,
  showSubmitbutton,
  addAdditionalData,
  updated,
  expand
}

// ignore: must_be_immutable
class GetUserTicketDataState extends TicketDetailState {
  TicketDetail? ticketDetailModel;
  TicketDetailAdditionalData additionalData;
  TicketDetailStateStatus? status;
  bool? isSubmitEnable;
  String? showMessage;
  Key? key;

  GetUserTicketDataState({
    this.ticketDetailModel,
    this.additionalData = const TicketDetailAdditionalData(),
    this.status = TicketDetailStateStatus.none,
    this.isSubmitEnable,
    this.showMessage,
    this.key,
  });

  // GetUserTicketDataState({
  //   this.showMessage,
  //   this.key,
  //   this.ticketDetailModel,
  //   this.additionalData,
  //   this.isSubmitEnable,
  //   this.status = TicketDetailStateStatus.none,
  // });

  GetUserTicketDataState copyWith(
      {TicketDetailStateStatus? status,
      Key? key,
      TicketDetail? ticketDetailModel,
      TicketDetailAdditionalData? additionalData,
      String? showMessage,
      bool? isSubmitEnable}) {
    return GetUserTicketDataState(
      showMessage: showMessage ?? this.showMessage,
      key: key ?? this.key,
      ticketDetailModel: ticketDetailModel ?? this.ticketDetailModel,
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
      additionalData: additionalData ?? this.additionalData,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props =>
      <Object?>[ticketDetailModel, isSubmitEnable, additionalData, key, status];
}
