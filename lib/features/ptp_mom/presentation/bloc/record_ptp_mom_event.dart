part of 'record_ptp_mom_bloc.dart';

abstract class RecordPtpMomEvent extends Equatable {
  const RecordPtpMomEvent();
}

class FieldChangeEvent extends RecordPtpMomEvent {
  @override
  List<Object?> get props => [];
}
