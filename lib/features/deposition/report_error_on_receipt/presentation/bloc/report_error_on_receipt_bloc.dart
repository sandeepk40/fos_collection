import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../data/datasource/remote/error_receipt_api.dart";
import "../../data/datasource/remote/report_error_receipt_api.dart";
import "../../data/repository_imp/error_receipt_repository_impl.dart";
import "../../data/repository_imp/report_error_receipt_repository_impl.dart";
import "../../domain/repositories/error_receipt_repository.dart";
import "../../domain/repositories/report_error_receipt_repository.dart";

part "report_error_on_receipt_event.dart";
part "report_error_on_receipt_state.dart";

class ReportErrorOnReceiptBloc
    extends Bloc<ReportErrorOnReceiptEvent, ReportErrorOnReceiptState> {
  ReceiptDataEntity? receiptDataEntity;
  late ErrorReceiptRepository errorReceiptRepository;
  late ReportErrReceiptRepository reportErrReceiptRepository;

  ReportErrorOnReceiptBloc(
      [ErrorReceiptRepository? errorReceiptRepo,
      ReportErrReceiptRepository? reportErrReceiptRepo])
      : super(ReportErrorOnReceiptState(key: UniqueKey())) {
    errorReceiptRepository = errorReceiptRepo ??
        ErrorReceiptRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          errorReceiptApi: ErrorReceiptApi(CollectionNetworkClient().dio),
          //errorReceiptApi: ErrorReceiptApi(DioHelper.getDioClientMockoon()),
        );

    reportErrReceiptRepository = reportErrReceiptRepo ??
        ReportErrReceiptRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          reportErrReceiptApi:
              ReportErrReceiptApi(CollectionNetworkClient().dio),
          // reportErrReceiptApi:
          //     ReportErrReceiptApi(DioHelper.getDioClientMockoon()),
        );

    on<GetReportErrorOnReceiptsEvent>(_getReportErrorOnReceiptsEvent);
    on<ReportErrorReceiptEvent>(_reportErrorReceiptEvent);
  }

  FutureOr<void> _getReportErrorOnReceiptsEvent(
      GetReportErrorOnReceiptsEvent event,
      Emitter<ReportErrorOnReceiptState> emit) async {
    emit(state.copyWith(
        reportErrorOnReceiptState: ReportErrorOnReceiptStatus.initial));
    final Result<ReceiptDataEntity> result =
        await errorReceiptRepository.fetchErrorReceiptDetails();
    if (result is Success<ReceiptDataEntity>) {
      receiptDataEntity = result.data;
      _handleSuccess(emit, result.data);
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
      ReceiptDataEntity receiptDataEntity) {
    ReceiptDataEntity entity = receiptDataEntity;
    emit(state.copyWith(
        reportErrorOnReceiptState: ReportErrorOnReceiptStatus.success,
        receiptDataEntity: entity));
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
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }
}
