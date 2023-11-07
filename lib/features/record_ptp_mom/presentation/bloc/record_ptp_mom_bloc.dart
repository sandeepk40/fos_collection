import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'record_ptp_mom_event.dart';
part 'record_ptp_mom_state.dart';

class RecordPtpMomBloc extends Bloc<RecordPtpMomEvent, RecordPtpMomState> {
  RecordPtpMomBloc() : super(RecordPtpMomInitial()) {
    on<RecordPtpMomEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
