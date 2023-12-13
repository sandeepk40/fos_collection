import 'dart:async';
import 'package:bloc/bloc.dart';
import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../record_ptp/domain/entities/record_ptp_entity.dart";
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

  late TextEditingController accountHolderNameTextController;
  late TextEditingController accountNumberTextController;
  late TextEditingController confirmAccountNumberTextController;
  late TextEditingController ddChequeNumberTextController;
  late TextEditingController totalTransactAmountTextController;
  late TextEditingController bankNameTextcontroller;
  late MasterDatabaseConnector _masterDatabaseConnector;

  CollectPaymentBloc(
    RecordPtpEntity recordPtpMomEntity, {
    RecordPtpRepository? recordPtpMomRepository,
    PTPMOMMasterDataRepository? masterDataRepositoryObj,
    MasterDatabaseConnector? masterDatabaseConnector,
  }) : super(CollectPaymentDataState()) {
    accountHolderNameTextController = TextEditingController();
    accountNumberTextController = TextEditingController();
    confirmAccountNumberTextController = TextEditingController();
    ddChequeNumberTextController = TextEditingController();
    totalTransactAmountTextController = TextEditingController();
    bankNameTextcontroller = TextEditingController();
    bankNameTextcontroller.text = "HDFC Malad Branch";
    paymentEntity.bankName = "HDFC Malad Branch";
    addListenerFormFields();
    paymentEntity.recordPtpEntity = recordPtpMomEntity;
    on<initialCollectPaymentEvent>(_initialSetup);
    on<CollectPaymentFieldChangeEvent>(_getFieldChange);

    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
  }

  void addListenerFormFields() {
    accountHolderNameTextController.addListener(() {
      paymentEntity.accountHolderName =
          accountHolderNameTextController.text.toString();
      add(CollectPaymentFieldChangeEvent());
    });
    accountNumberTextController.addListener(() {
      paymentEntity.accountNumber = accountNumberTextController.text.toString();
      add(CollectPaymentFieldChangeEvent());
    });
    confirmAccountNumberTextController.addListener(() {
      paymentEntity.confirmAccountNumber =
          confirmAccountNumberTextController.text.toString();
      add(CollectPaymentFieldChangeEvent());
    });
    ddChequeNumberTextController.addListener(() {
      if (paymentEntity.recordPtpEntity!.selectSubDispositionEntity!.name
          .contains(kCheque)) {
        paymentEntity.chequeNumber =
            ddChequeNumberTextController.text.toString();
      } else if (paymentEntity.recordPtpEntity!.selectSubDispositionEntity!.name
          .contains(kDD)) {
        paymentEntity.ddNumber = ddChequeNumberTextController.text.toString();
      }
      add(CollectPaymentFieldChangeEvent());
    });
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
      case CollectPaymentEnum.calenderDate:
        {
          paymentEntity.calenderDate = event.selectedFieldValue ?? "";
          break;
        }
      case CollectPaymentEnum.ifsc:
        {
          paymentEntity.ifsc = event.selectedFieldValue ?? "";
          break;
        }
    }
    _checkValidationsAndEmit();
  }

  void _checkValidationsAndEmit() {
    CollectionPaymentFieldError? collectionPaymentFieldError;
    bool isDataValid = true;
    if (paymentEntity.accountNumber != paymentEntity.confirmAccountNumber &&
        paymentEntity.confirmAccountNumber.isNotEmpty) {
      isDataValid = false;
      collectionPaymentFieldError = CollectionPaymentFieldError(
          errorMessage: kAccountNumberDoesNotMatched,
          collectPaymentEnum: CollectPaymentEnum.confirmAccountNumber);
    }
    if (paymentEntity.accountHolderName.isEmpty) {
      isDataValid = false;
    }
    if (paymentEntity.accountNumber.isEmpty) {
      isDataValid = false;
    }
    if (paymentEntity.confirmAccountNumber.isEmpty) {
      isDataValid = false;
    }
    if (paymentEntity.calenderDate.isEmpty) {
      isDataValid = false;
    }
    if (paymentEntity.ifsc.isEmpty) {
      isDataValid = false;
    }
    if (paymentEntity.bankName.isEmpty) {
      isDataValid = false;
    }
    if (paymentEntity.recordPtpEntity!.selectSubDispositionEntity!.name
        .contains(kCheque)) {
      if (paymentEntity.chequeNumber.isEmpty) {
        isDataValid = false;
      }
    } else if (paymentEntity.recordPtpEntity!.selectSubDispositionEntity!.name
        .contains(kDD)) {
      if (paymentEntity.ddNumber.isEmpty) {
        isDataValid = false;
      }
    }
    emit(state.copyWith(
        key: UniqueKey(),
        paymentEntity: paymentEntity,
        collectionPaymentFieldError: collectionPaymentFieldError,
        isSubmitEnable: isDataValid));
  }

  Future<List<String>> getNEFTCodeMasterResponse(String searchString) async {
    try {
      return _masterDatabaseConnector.queryNEFTCodeInBankMaster(
          searchString: searchString);
    } catch (e) {
      return [];
    }
  }
}
