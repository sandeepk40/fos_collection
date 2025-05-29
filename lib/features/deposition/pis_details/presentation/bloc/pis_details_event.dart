part of "pis_details_bloc.dart";

sealed class PISDetailsEvent extends Equatable {
  const PISDetailsEvent();

  @override
  List<Object> get props => [];
}

final class GetPISDetailsEvent extends PISDetailsEvent {
  final PISDetailsRequestModel pisDetailsRequestModel;
  const GetPISDetailsEvent({required this.pisDetailsRequestModel});
}

final class ShowRejectedPISDetailsEvent extends PISDetailsEvent {
  final PISDetailsEntity? rejectedPisDetailsEntity;
  ShowRejectedPISDetailsEvent(this.rejectedPisDetailsEntity);
}

final class OnRectifyClickEvent extends PISDetailsEvent {
  final PISDetailsEntity? pisDetailsEntity;
  OnRectifyClickEvent(this.pisDetailsEntity);
}

final class OnViewReceiptPDFClickEvent extends PISDetailsEvent {
  final ReceiptDataEntity? receiptDataEntity;
  OnViewReceiptPDFClickEvent(this.receiptDataEntity);
}

final class PISResetStateEvent extends PISDetailsEvent {}
