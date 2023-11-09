part of 'record_ptp_mom_bloc.dart';

abstract class RecordPtpMomEvent extends Equatable {
  const RecordPtpMomEvent();
}

class OnSearchIconTapEvent extends RecordPtpMomEvent {
  final AccountDetailsRequestModel? accountDetailsRequestModel;

  const OnSearchIconTapEvent(
      {this.accountDetailsRequestModel});

  @override
  List<Object?> get props => [accountDetailsRequestModel];
}

class FieldChangeEvent extends RecordPtpMomEvent {
  @override
  List<Object?> get props => [];
}
