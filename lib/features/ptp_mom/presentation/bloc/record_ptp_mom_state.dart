part of 'record_ptp_mom_bloc.dart';

abstract class RecordPtpMomState extends Equatable {
  const RecordPtpMomState();
}

class RecordPtpMomInitial extends RecordPtpMomState {
  @override
  List<Object> get props => [];
}

class RecordPtpAccountDetailsFailedState extends RecordPtpMomState {
  const RecordPtpAccountDetailsFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class RecordPtpAccountDetailsCompletedState extends RecordPtpMomState {
  final AccountDetailsEntity accountDetailsEntity;

  @override
  List<Object> get props => [accountDetailsEntity];

  const RecordPtpAccountDetailsCompletedState(
      {required this.accountDetailsEntity});
}
