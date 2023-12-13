import "dart:async";

import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../domain/entities/record_ptp_entity.dart";
import "payment_link_event.dart";
import "payment_link_state.dart";

class PaymentLinkBloc extends Bloc<PaymentLinkEvent, PaymentLinkDataState> {
  RecordPtpEntity? ptpEntity;

  PaymentLinkBloc({RecordPtpEntity? recordPtpMomEntity})
      : super(PaymentLinkDataState()) {
    ptpEntity = recordPtpMomEntity;
    on<InitialPaymentLinkEvent>(_initialSetup);
    on<PaymentLinkFieldChangeEvent>(_getFieldChange);
  }

  FutureOr<void> _initialSetup(
      InitialPaymentLinkEvent event, Emitter<PaymentLinkDataState> emit) async {
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: validateContact(),
        ptpEntity: ptpEntity));
  }

  FutureOr<void> _getFieldChange(PaymentLinkFieldChangeEvent event,
      Emitter<PaymentLinkDataState> emit) async {
    ptpEntity?.selectContactEntity = event.selectContactEntity;
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: validateContact(),
        ptpEntity: ptpEntity));
  }

  bool validateContact() {
    return ptpEntity?.selectContactEntity == null ? false : true;
  }
}
