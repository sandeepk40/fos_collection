import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';

part 'dynamic_qr_code_event.dart';

part 'dynamic_qr_code_state.dart';

class DynamicQrCodeBloc
    extends Bloc<DynamicQrCodeEvent, DynamicQrCodeDataState> {
  DynamicQrCodeBloc()
      : super(DynamicQrCodeDataState(
            dynamicQrCodeStatus: DynamicQrCodeStatus.initial)) {
    on<DynamicQrCodeDataEvent>(_initialData);
  }

  FutureOr<void> _initialData(DynamicQrCodeDataEvent event,
      Emitter<DynamicQrCodeDataState> emit) async {
    emit(state.copyWith(
        hpaNumber: event.hpaNumber,
        amount: event.amount,
        mobileNumber: event.mobileNumber,
        dynamicQrCodeStatus: DynamicQrCodeStatus.loaded));
  }
}
