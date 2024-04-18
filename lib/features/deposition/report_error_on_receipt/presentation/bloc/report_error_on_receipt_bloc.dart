import "dart:async";

import "package:bloc/bloc.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../data/datasource/remote/error_receipt_api.dart";
import "../../data/datasource/remote/get_rejected_receipts_api.dart";
import "../../data/datasource/remote/report_error_receipt_api.dart";
import "../../data/repository_imp/error_receipt_repository_impl.dart";
import "../../data/repository_imp/rejected_receipts_repository_impl.dart";
import "../../data/repository_imp/report_error_receipt_repository_impl.dart";
import "../../domain/repositories/error_receipt_repository.dart";
import "../../domain/repositories/rejected_receipts_repository.dart";
import "../../domain/repositories/report_error_receipt_repository.dart";

part "report_error_on_receipt_event.dart";
part "report_error_on_receipt_state.dart";

class ReportErrorOnReceiptBloc
    extends Bloc<ReportErrorOnReceiptEvent, ReportErrorOnReceiptState> {
  late ErrorReceiptRepository errorReceiptRepository;
  late ReportErrReceiptRepository reportErrReceiptRepository;
  late AllocatedAccountSyncDBSource _accountSyncDb;
  late RejectedReceiptsRepository rejectedReceiptsRepository;
  int stateCounter = 0;

  ReportErrorOnReceiptBloc([
    ErrorReceiptRepository? errorReceiptRepo,
    ReportErrReceiptRepository? reportErrReceiptRepo,
    AllocatedAccountSyncDBSource? accountSyncDb,
    RejectedReceiptsRepository? rejectedReceiptsRepo
  ]) : super(ReportErrorOnReceiptState(key: UniqueKey())) {
    errorReceiptRepository = errorReceiptRepo ??
        ErrorReceiptRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          errorReceiptApi: ErrorReceiptApi(CollectionNetworkClient().dio),
          //errorReceiptApi: ErrorReceiptApi(DioHelper.getDioClientMockoon()),
        );

    rejectedReceiptsRepository = rejectedReceiptsRepo ??
        RejectedReceiptsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          rejectedReceiptsApi:
              RejectedReceiptsApi(CollectionNetworkClient().dio),
          //rejectedReceiptsApi:
          //  RejectedReceiptsApi(DioHelper.getDioClientMockoon()),
        );

    reportErrReceiptRepository = reportErrReceiptRepo ??
        ReportErrReceiptRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          reportErrReceiptApi:
              ReportErrReceiptApi(CollectionNetworkClient().dio),
        );
    _accountSyncDb = accountSyncDb ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
    on<GetReportErrorOnReceiptsEvent>(_getReportErrorOnReceiptsEvent);
    on<ReportErrorReceiptEvent>(_reportErrorReceiptEvent);
    on<SelectManuallyReceiptsEvent>(_selectManuallyReceiptsEvent);
  }

  FutureOr<void> _getReportErrorOnReceiptsEvent(
      GetReportErrorOnReceiptsEvent event,
      Emitter<ReportErrorOnReceiptState> emit) async {
    emit(state.copyWith(
        reportErrorOnReceiptState: ReportErrorOnReceiptStatus.initial));
    final Result<ReceiptDataEntity> result =
        await errorReceiptRepository.fetchErrorReceiptDetails();
    if (result is Success<ReceiptDataEntity>) {
      _handleSuccess(emit, receiptDataEntity: result.data);
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
    await _getRejectedReceipts(emit);
  }

  Future<void> _getRejectedReceipts(
      Emitter<ReportErrorOnReceiptState> emit) async {
    final Result<List<ReceiptDataEntity>> result =
        await rejectedReceiptsRepository.fetchRejectedReceipts();
    if (result is Success<List<ReceiptDataEntity>>) {
      _handleSuccess(emit,
          receiptDataEntity: state.receiptDataEntity,
          rejectedReceipts: result.data);
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }

  void _handleFailure(Emitter<ReportErrorOnReceiptState> emit, Fail failure) {
    emit(state.copyWith(
        reportErrorOnReceiptState: ReportErrorOnReceiptStatus.failure,
        errorMessage: failure.errorMessage ?? ""));
  }

  void _handleSuccess(Emitter<ReportErrorOnReceiptState> emit,
      {ReceiptDataEntity? receiptDataEntity,
      List<ReceiptDataEntity>? rejectedReceipts}) {
    ReceiptDataEntity? entity = receiptDataEntity;
    emit(state.copyWith(
        reportErrorOnReceiptState: ReportErrorOnReceiptStatus.success,
        receiptDataEntity: entity,
        rejectedReceipts: rejectedReceipts));
  }

  FutureOr<void> _reportErrorReceiptEvent(ReportErrorReceiptEvent event,
      Emitter<ReportErrorOnReceiptState> emit) async {
    emit(state.copyWith(
        reportErrorOnReceiptState: ReportErrorOnReceiptStatus.initial));
    final Result<ReceiptDataEntity> result =
        await reportErrReceiptRepository.reportErrorReceipt(event.receiptNo);
    if (result is Success<ReceiptDataEntity>) {
      emit(state.copyWith(
          key: UniqueKey(),
          reportErrorOnReceiptState:
              ReportErrorOnReceiptStatus.reportErrSuccess));
      //update payment history receipt status in local db
      _accountSyncDb.updatePaymentReceiptStatus(
          hpaNumber: result.data.hpaNo ?? "",
          hasError: true, //reporting this receipt as error receipt
          receiptNo: event.receiptNo);
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _selectManuallyReceiptsEvent(SelectManuallyReceiptsEvent event,
      Emitter<ReportErrorOnReceiptState> emit) {
    List<ReceiptDataEntity> selectedReceipts = [];

    if (event.isRecentReceipt ?? false) {
      state.receiptDataEntity?.isSelected = event.selectedValue ?? false;
    } else {
      state.rejectedReceipts?[event.index].isSelected =
          event.selectedValue ?? false;
    }
    if (state.receiptDataEntity != null &&
        state.receiptDataEntity!.isSelected) {
      selectedReceipts.add(state.receiptDataEntity!);
    }
    List<ReceiptDataEntity> selectedRejectedReceipts = state.rejectedReceipts
            ?.where((element) => element.isSelected)
            .toList() ??
        [];
    selectedReceipts.addAll(selectedRejectedReceipts);
    emit(state.copyWith(
      key: ValueKey(_uniqueStateCounter()),
      reportErrorOnReceiptState: ReportErrorOnReceiptStatus.success,
      selectedReceipts: selectedReceipts,
      enableReportErrReceiptButton:
          (state.receiptDataEntity?.isSelected ?? false) ||
              selectedRejectedReceipts.isNotEmpty,
    ));
  }

  int _uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }
}
