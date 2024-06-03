import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/attachment_download_api.dart";
import "../../data/datasource/remote/disposition_history_details_api.dart";
import "../../data/repository_impl/attachment_download_repository_impl.dart";
import "../../data/repository_impl/disposition_history_details_repository_impl.dart";
import "../../domain/entities/attachment_download_entity.dart";
import "../../domain/entities/disposition_history_details_entity.dart";
import "../../domain/repositories/attachment_download_repository.dart";
import "../../domain/repositories/disposition_history_details_repository.dart";

part "disposition_history_details_event.dart";

part "disposition_history_details_state.dart";

class DispositionHistoryDetailsBloc extends Bloc<PtpMomHistoryDetailsEvent,
    DispositionHistoryDetailsDataState> {
  late DispositionHistoryDetailsRepository ptpMomHistoryDetailsRepo;
  late AttachmentDownloadRepository _attachmentDownloadRepository;

  DispositionHistoryDetailsBloc(
      {DispositionHistoryDetailsRepository? ptpMomHistoryDetails,
      AttachmentDownloadRepository? attachmentDownloadRepository})
      : super(DispositionHistoryDetailsDataState()) {
    ptpMomHistoryDetailsRepo = ptpMomHistoryDetails ??
        DispositionHistoryDetailsRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          dispositionHistoryDetailsApi:
              DispositionHistoryDetailsApi(CollectionNetworkClient().dio),
        );
    _attachmentDownloadRepository = attachmentDownloadRepository ??
        AttachmentDownloadRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          attachmentDownloadApi:
              AttachmentDownloadApi(CollectionNetworkClient().dio),
        );
    on<IntialDataHistoryDetailsEvent>(_fetchIntialData);
    on<DispositionHistoryDetailsApiEvent>(_fetchPtpMomDetailsHistory);
    on<AttachmentDownloadApiEvent>(_fetchAttachmentDownload);
  }

  FutureOr<void> _fetchAttachmentDownload(AttachmentDownloadApiEvent event,
      Emitter<DispositionHistoryDetailsDataState> emit) async {
    emit(state.copyWith(
        showLoader: true,
        ptpMomHistoryDetailsStatus:
            DispositionHistoryDetailsStatus.ptpMomHistoryDetailsSuccess));
    final Result<AttachmentDownloadEntity> result =
        await _attachmentDownloadRepository
            .attachmentDownload(event.documentVersionId);
    if (result is Success<AttachmentDownloadEntity>) {
      emit(state.copyWith(
          showLoader: false,
          fileType: event.fileType,
          fileName: event.fileName,
          attachmentData: result.data.convertStatCardToBase64(),
          ptpMomHistoryDetailsStatus:
              DispositionHistoryDetailsStatus.ptpMomHistoryDetailsSuccess));
    } else if (result is Fail) {
      if ((result as Fail).errorCode == noInternetConnection) {
        emit(state.copyWith(
            showLoader: false,
            ptpMomHistoryDetailsStatus:
                DispositionHistoryDetailsStatus.ptpMomHistoryDetailsSuccess,
            errorMessage: noInternetConnection));
      } else {
        emit(state.copyWith(
            showLoader: false,
            ptpMomHistoryDetailsStatus:
                DispositionHistoryDetailsStatus.ptpMomHistoryDetailsSuccess,
            errorMessage: (result as Fail).errorMessage ?? ""));
      }
    }
  }

  FutureOr<void> _fetchPtpMomDetailsHistory(
      DispositionHistoryDetailsApiEvent event,
      Emitter<DispositionHistoryDetailsDataState> emit) async {
    emit(state.copyWith(
        ptpMomHistoryDetailsStatus: DispositionHistoryDetailsStatus.loading));
    final Result<DispositionHistoryDetailsEntity> result =
        await ptpMomHistoryDetailsRepo.fetchDispositionHistoryDetails(
            event.hpaNumber, event.refrenceNumber);
    if (result is Success<DispositionHistoryDetailsEntity>) {
      emit(state.copyWith(
          ptpMomHistoryDetailsEntity: result.data,
          ptpMomHistoryDetailsStatus:
              DispositionHistoryDetailsStatus.ptpMomHistoryDetailsSuccess));
    } else if (result is Fail) {
      if ((result as Fail).errorCode == noInternetConnection) {
        emit(state.copyWith(
            ptpMomHistoryDetailsStatus:
                DispositionHistoryDetailsStatus.ptpMomHistoryDetailsFailure,
            errorMessage: noInternetConnection));
      } else {
        emit(state.copyWith(
            ptpMomHistoryDetailsStatus:
                DispositionHistoryDetailsStatus.ptpMomHistoryDetailsFailure,
            errorMessage: (result as Fail).errorMessage ?? ""));
      }
    }
  }

  FutureOr<void> _fetchIntialData(IntialDataHistoryDetailsEvent event,
      Emitter<DispositionHistoryDetailsDataState> emit) async {
    add(DispositionHistoryDetailsApiEvent(
        hpaNumber: event.hpaNumber, refrenceNumber: event.refrenceNumber));
  }
}
