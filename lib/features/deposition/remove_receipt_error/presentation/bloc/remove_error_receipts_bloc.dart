import "dart:async";

import "package:bloc/bloc.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/account_details/data/repository_imp/receipt_pdf_repository_impl.dart";
import "../../../../accounts/account_details/domain/entities/receipt_pdf_entity.dart";
import "../../../../accounts/account_details/domain/repositories/receipt_pdf_repository.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../data/datasource/remote/get_error_receipts_api.dart";
import "../../data/datasource/remote/update_receipt_status_api.dart";
import "../../data/model/update_receipt_status_request_model.dart";
import "../../data/repositories_impl/get_error_receipts_repository_impl.dart";
import "../../data/repositories_impl/update_receipt_status_repository_impl.dart";
import "../../domain/entities/error_receipts_entity.dart";
import "../../domain/entities/update_receipts_status_entity.dart";
import "../../domain/repositories/get_error_receipts_repository.dart";
import "../../domain/repositories/update_receipt_status_repository.dart";

part "remove_error_receipts_event.dart";
part "remove_error_receipts_state.dart";

class RemoveErrorReceiptsBloc
    extends Bloc<RemoveErrorReceiptsEvent, RemoveErrorReceiptsState> {
  late GetErrorReceiptsRepository getErrorReceiptsRepository;
  late UpdateReceiptStatusRepository updateReceiptStatusRepository;
  late AllocatedAccountSyncDBSource _accountSyncDb;
  late ReceiptPDFRepository _receiptPDFRepository;

  int stateCounter = 0;

  RemoveErrorReceiptsBloc({
    GetErrorReceiptsRepository? getErrorReceiptsRepo,
    UpdateReceiptStatusRepository? updateReceiptStatusRepo,
    AllocatedAccountSyncDBSource? accountSyncDb,
    ReceiptPDFRepository? receiptPDFRepo,
  }) : super(RemoveErrorReceiptsState()) {
    getErrorReceiptsRepository = getErrorReceiptsRepo ??
        GetErrorReceiptsRepositoryImpl(
          getErrorReceiptsApi:
              GetErrorReceiptsApi(CollectionNetworkClient().dio),
        );
    updateReceiptStatusRepository = updateReceiptStatusRepo ??
        UpdateReceiptsStatusRepositoryImpl(
          updateReceiptStatusApi:
              UpdateReceiptStatusApi(CollectionNetworkClient().dio),
        );
    _accountSyncDb = accountSyncDb ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
    _receiptPDFRepository = receiptPDFRepo ??
        ReceiptPDFRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    on<GetErrorReceiptsEvent>(_getErrorReceipts);
    on<SelectAllErrReceiptsEvent>(_selectAllErrReceipts);
    on<SelectManuallyErrReceiptsEvent>(_selectManuallyErrReceipts);
    on<UpdateReceiptStatusEvent>(_updateReceiptStatusEvent);
    on<OnViewReceiptPDFClickEvent>(_onViewReceiptPDFClick);
    on<RemoveErrorResetStateEvent>(_resetStateStatusEvent);
  }

  FutureOr<void> _resetStateStatusEvent(RemoveErrorResetStateEvent event,
      Emitter<RemoveErrorReceiptsState> emit) async {
    emit(state.copyWith(
      removeErrorReceiptsStatus: RemoveErrorReceiptsStatus.errReceiptsSuccess,
    ));
  }

  int _uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  FutureOr<void> _getErrorReceipts(GetErrorReceiptsEvent event,
      Emitter<RemoveErrorReceiptsState> emit) async {
    emit(state.copyWith(
        removeErrorReceiptsStatus: RemoveErrorReceiptsStatus.initial));

    final Result<ErrorReceiptsEntity> result =
        await getErrorReceiptsRepository.getErrorReceipts();
    if (result is Success<ErrorReceiptsEntity>) {
      ErrorReceiptsEntity? errReceipts = result.data;
      emit(state.copyWith(
        key: ValueKey(_uniqueStateCounter()),
        removeErrorReceiptsStatus: RemoveErrorReceiptsStatus.errReceiptsSuccess,
        errorReceiptsEntity: errReceipts,
      ));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          removeErrorReceiptsStatus: RemoveErrorReceiptsStatus.failure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _selectAllErrReceipts(
      SelectAllErrReceiptsEvent event, Emitter<RemoveErrorReceiptsState> emit) {
    List<ReceiptDataEntity> allErrReceipts = [];
    allErrReceipts.addAll((state.errorReceiptsEntity?.cashErrReceipts ?? []) +
        (state.errorReceiptsEntity?.chequeErrReceipts ?? []) +
        (state.errorReceiptsEntity?.ddErrReceipts ?? []));
    for (var element in allErrReceipts) {
      element.isSelected = event.selectAllValue ?? false;
    }
    emit(
      state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          removeErrorReceiptsStatus:
              RemoveErrorReceiptsStatus.errReceiptsSuccess,
          isSelectAll: event.selectAllValue,
          enableRemoveErrReceiptButton: event.selectAllValue,
          selectedReceipts: allErrReceipts),
    );
  }

  FutureOr<void> _selectManuallyErrReceipts(
      SelectManuallyErrReceiptsEvent event,
      Emitter<RemoveErrorReceiptsState> emit) {
    switch (event.paymentMode) {
      case kCash:
        state.errorReceiptsEntity?.cashErrReceipts?[event.index].isSelected =
            event.selectedValue ?? false;
        break;
      case kCheque:
        state.errorReceiptsEntity?.chequeErrReceipts?[event.index].isSelected =
            event.selectedValue ?? false;
        break;
      case kDD:
        state.errorReceiptsEntity?.ddErrReceipts?[event.index].isSelected =
            event.selectedValue ?? false;
        break;
    }
    List<ReceiptDataEntity> selectedReceipts = [];
    List<ReceiptDataEntity> selectedCashReceipts = state
            .errorReceiptsEntity?.cashErrReceipts
            ?.where((element) => element.isSelected)
            .toList() ??
        [];
    List<ReceiptDataEntity> selectedChequeReceipts = state
            .errorReceiptsEntity?.chequeErrReceipts
            ?.where((element) => element.isSelected)
            .toList() ??
        [];

    List<ReceiptDataEntity> selectedDDReceipts = state
            .errorReceiptsEntity?.ddErrReceipts
            ?.where((element) => element.isSelected)
            .toList() ??
        [];
    selectedReceipts.addAll(
        selectedCashReceipts + selectedChequeReceipts + selectedDDReceipts);

    emit(state.copyWith(
      key: ValueKey(_uniqueStateCounter()),
      removeErrorReceiptsStatus: RemoveErrorReceiptsStatus.errReceiptsSuccess,
      isSelectAll: (state.errorReceiptsEntity?.ddErrReceipts
                  ?.where((element) => !(element.isSelected))
                  .isEmpty ??
              false) &&
          (state.errorReceiptsEntity?.cashErrReceipts
                  ?.where((element) => !(element.isSelected))
                  .isEmpty ??
              false) &&
          (state.errorReceiptsEntity?.chequeErrReceipts
                  ?.where((element) => !(element.isSelected))
                  .isEmpty ??
              false),
      selectedReceipts: selectedReceipts,
      enableRemoveErrReceiptButton: (selectedCashReceipts.isNotEmpty) ||
          (selectedChequeReceipts.isNotEmpty) ||
          (selectedDDReceipts.isNotEmpty),
    ));
  }

  FutureOr<void> _updateReceiptStatusEvent(UpdateReceiptStatusEvent event,
      Emitter<RemoveErrorReceiptsState> emit) async {
    emit(state.copyWith(
        removeErrorReceiptsStatus: RemoveErrorReceiptsStatus.initial));

    final Result<UpdateReceiptsStatusEntity> result =
        await updateReceiptStatusRepository
            .updateReceiptsStatus(event.updateReceiptStatusRequestModel);
    if (result is Success<UpdateReceiptsStatusEntity>) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          removeErrorReceiptsStatus:
              RemoveErrorReceiptsStatus.updateReceiptStatusSuccess,
          updateReceiptsStatusEntity: result.data));

      //update payment history receipt status in local db
      for (final item in state.selectedReceipts) {
        _accountSyncDb.updatePaymentReceiptStatus(
            hpaNumber: item.hpaNo ?? "",
            hasError: item.hasError ?? false,
            receiptNo: item.receiptNo ?? "");
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          removeErrorReceiptsStatus:
              RemoveErrorReceiptsStatus.updateReceiptStatusFailure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _onViewReceiptPDFClick(OnViewReceiptPDFClickEvent event,
      Emitter<RemoveErrorReceiptsState> emit) async {
    emit(state.copyWith(
        removeErrorReceiptsStatus:
            RemoveErrorReceiptsStatus.viewReceiptPDFLoading));
    final Result<ReceiptPDFEntity> result = await _receiptPDFRepository
        .getReceiptPDF(receiptNo: event.receiptDataEntity?.receiptNo ?? "");

    if (result is Success<ReceiptPDFEntity>) {
      emit(state.copyWith(
        removeErrorReceiptsStatus:
            RemoveErrorReceiptsStatus.viewReceiptPDFSuccess,
        docType: FileType.pdf,
        receiptPDFData: result.data.convertStatCardToBase64(),
        fileName: "Receipt - ${event.receiptDataEntity?.receiptNo}",
      ));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(_uniqueStateCounter()),
          removeErrorReceiptsStatus: RemoveErrorReceiptsStatus.failure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }
}
