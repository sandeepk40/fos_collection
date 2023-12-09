import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';

import "../../../allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "../../../record_ptp/domain/repositories/record_ptp_repository.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../domain/entities/collect_payment_enum.dart";
import "../../domain/entities/denomination_entity.dart";

part 'collect_payment_event.dart';
part 'collect_payment_state.dart';

class CollectPaymentBloc extends Bloc<CollectPaymentEvent, CollectPaymentDataState> {
  CollectionPaymentEntity payentEntity = CollectionPaymentEntity();

  CollectPaymentBloc({RecordPtpRepository? recordPtpMomRepository,
    PTPMOMMasterDataRepository? masterDataRepositoryObj,
  }) : super(CollectPaymentDataState(denominationList: [DenominationEntity("500", 0, 0)])) {
    on<CollectPaymentFieldChangeEvent>(_getFieldChange);
  }

  FutureOr<void> _getFieldChange(CollectPaymentFieldChangeEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    switch (event.selectField) {
      case CollectPaymentEnum.denominationList:
        payentEntity.denominationList = event.denominationList;
    }
    emit(CollectPaymentDataState(denominationList: payentEntity.denominationList));
  }

}
