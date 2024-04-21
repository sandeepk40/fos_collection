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
  TicketDetailAdditionalData? additionalData;
  final TicketDetailStateStatus? status;
  bool? isSubmitEnable;
  String? showMessage;
  bool? isExpanded;
  final Key? key;

  GetUserTicketDataState({
    this.showMessage,
    this.key,
    this.ticketDetailModel,
    this.additionalData,
    this.isSubmitEnable,
    this.isExpanded,
    this.status = TicketDetailStateStatus.none,
  });

  GetUserTicketDataState copyWith(
      {TicketDetailStateStatus? status,
      Key? key,
      TicketDetail? ticketDetailModel,
      TicketDetailAdditionalData? additionalData,
      bool? isExpanded,
      String? showMessage,
      bool? isSubmitEnable}) {
    return GetUserTicketDataState(
        isExpanded: this.isExpanded ?? isExpanded,
        showMessage: this.showMessage ?? showMessage,
        key: key ?? this.key,
        ticketDetailModel: ticketDetailModel,
        isSubmitEnable: this.isSubmitEnable ?? isSubmitEnable,
        additionalData: this.additionalData ?? additionalData,
        status: status ?? this.status);
  }

  @override
  List<Object?> get props => <Object?>[
        ticketDetailModel,
        isSubmitEnable,
        isExpanded,
        additionalData,
        key
      ];
}
