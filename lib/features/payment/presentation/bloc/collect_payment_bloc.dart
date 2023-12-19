import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';

import "../../../../core/constants/app_strings.dart";
import "../../../allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "../../../record_ptp/domain/repositories/record_ptp_repository.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../domain/entities/collect_payment_enum.dart";
import "../../domain/entities/denomination_entity.dart";
import "../../domain/entities/transaction_type_entity.dart";

part 'collect_payment_event.dart';

part 'collect_payment_state.dart';

class CollectPaymentBloc
    extends Bloc<CollectPaymentEvent, CollectPaymentDataState> {
  CollectionPaymentEntity paymentEntity = CollectionPaymentEntity();

  CollectPaymentBloc(
    RecordPtpEntity recordPtpMomEntity, {
    RecordPtpRepository? recordPtpMomRepository,
    PTPMOMMasterDataRepository? masterDataRepositoryObj,
  }) : super(CollectPaymentDataState()) {
    paymentEntity.recordPtpEntity = recordPtpMomEntity;
    on<initialCollectPaymentEvent>(_initialSetup);
    on<CollectPaymentFieldChangeEvent>(_getFieldChange);
  }

  FutureOr<void> _initialSetup(initialCollectPaymentEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    paymentEntity.transactionList = [
      TransactionType(kInstallmentAmount, 0, "")
    ];
    paymentEntity.denominationList = [DenominationEntity("500", 0, 0)];
    emit(state.copyWith(key: UniqueKey(), paymentEntity: paymentEntity));
  }

  FutureOr<void> _getFieldChange(CollectPaymentFieldChangeEvent event,
      Emitter<CollectPaymentDataState> emit) async {
    switch (event.selectField) {
      case CollectPaymentEnum.denominationList:
        {
          paymentEntity.denominationList = event.denominationList;
          paymentEntity.totalNoteAndCoins = paymentEntity.denominationList
              ?.fold<int>(0, (sum, item) => sum + item.quantity);
          paymentEntity.totalReceivedAmount = paymentEntity.denominationList
              ?.fold<int>(0, (sum, item) => sum + item.total);
          break;
        }
      case CollectPaymentEnum.transactionList:
        {
          paymentEntity.transactionList = event.transactionList;
          paymentEntity.amountToBeCollected = paymentEntity.transactionList
                  ?.fold<int>(0, (sum, item) => sum + item.value) ??
              0;
          break;
        }
      case CollectPaymentEnum.accountHolderName:
        {
          paymentEntity.accountHolderName = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.accountNumber:
        {
          paymentEntity.accountNumber = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.confirmAccountNumber:
        {
          paymentEntity.confirmAccountNumber = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.ddChequeNumber:
        {
          if (paymentEntity.recordPtpEntity!.selectSubDispositionEntity!.name
              .contains(kCheque)) {
            paymentEntity.chequeNumber = event.selectedFieldValue ?? "";
          } else if (paymentEntity
              .recordPtpEntity!.selectSubDispositionEntity!.name
              .contains(kDD)) {
            paymentEntity.ddNumber = event.selectedFieldValue ?? "";
          }
          break;
        }
      case CollectPaymentEnum.ifsc:
        {
          paymentEntity.ifsc = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.calenderDate:
        {
          paymentEntity.calenderDate = event.selectedFieldValue ?? "";
          break;
        }
    }
    emit(state.copyWith(
      key: UniqueKey(),
      paymentEntity: paymentEntity,
    ));
  }
}
