import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import 'package:meta/meta.dart';

part 'pay_in_slip_details_event.dart';
part 'pay_in_slip_details_state.dart';

class PayInSlipDetailsBloc extends Bloc<PayInSlipDetailsEvent, PayInSlipDetailsState> {
  PayInSlipDetailsBloc() : super(PayInSlipDetailsInitial()) {
    on<PayInSlipDetailsEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
