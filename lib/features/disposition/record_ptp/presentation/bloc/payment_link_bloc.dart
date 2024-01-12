import "dart:async";

import "package:dls/assets/app_asset.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "record_ptp_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/record_ptp_api.dart";
import "../../data/model/record_ptp_response_model.dart";
import "../../data/repository_impl/record_ptp_repository_impl.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/repositories/record_ptp_repository.dart";
import "payment_link_event.dart";
import "payment_link_state.dart";

class PaymentLinkBloc extends Bloc<PaymentLinkEvent, PaymentLinkDataState> {
  RecordPtpEntity? ptpEntity;
  late RecordPtpRepository recordPtpMomRepository;

  PaymentLinkBloc({RecordPtpRepository? recordPtpMomRepository})
      : super(PaymentLinkDataState()) {
    this.recordPtpMomRepository = recordPtpMomRepository ??
        RecordPtpMomRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            recordPtpMomApi: RecordPtpApi(CollectionNetworkClient().dio));
    on<InitialPaymentLinkEvent>(_initialSetup);
    on<PaymentLinkFieldChangeEvent>(_getFieldChange);
    on<PaymentLinkSubmitEvent>(_submitButtonClicked);
    on<PaymentLinkOverDueInfoTappedEvent>(_infoButtonClicked);
  }

  FutureOr<void> _initialSetup(
      InitialPaymentLinkEvent event, Emitter<PaymentLinkDataState> emit) async {
    ptpEntity = event.recordPtpEntity;
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: validateContact(),
        ptpEntity: ptpEntity));
  }

  FutureOr<void> _getFieldChange(PaymentLinkFieldChangeEvent event,
      Emitter<PaymentLinkDataState> emit) async {
    ptpEntity?.selectedPhoneIndex = event.selectedContactNumberIndex;
    _getContactNumberText();
    emit(state.copyWith(
        key: UniqueKey(),
        isSubmitEnable: validateContact(),
        ptpEntity: ptpEntity));
  }

  FutureOr<void> _infoButtonClicked(PaymentLinkOverDueInfoTappedEvent event,
      Emitter<PaymentLinkDataState> emit) async {
    emit(state.copyWith(
        key: UniqueKey(),
        showInfoView: !(state.showInfoView ?? false),
        ptpEntity: ptpEntity));
  }

  FutureOr<void> _submitButtonClicked(
      PaymentLinkSubmitEvent event, Emitter<PaymentLinkDataState> emit) async {
    emit(state.copyWith(showLoader: true));
    final Result<RecordPtpResponseModel> result =
        await recordPtpMomRepository.recordPtpMom(recordPtpEntity: ptpEntity);
    if (result is Success<RecordPtpResponseModel>) {
      handleRecordPtpSuccess(emit, result);
    } else if (result is Fail) {
      handleRecordPtpMomFailure(emit, result as Fail);
    }
  }

  void handleRecordPtpMomFailure(
      Emitter<PaymentLinkDataState> emit, Fail result) {
    emit(state.copyWith(
      showLoader: false,
      recordPtpMomAlert: RecordPtpAlert(
          image: AppAsset.document_failed,
          title: kPtpFailure,
          description: result.errorMessage ?? ""),
    ));
  }

  void handleRecordPtpSuccess(Emitter<PaymentLinkDataState> emit,
      Success<RecordPtpResponseModel> result) {
    emit(state.copyWith(
      showLoader: false,
      recordPtpMomAlert: RecordPtpAlert(
          image: AppAsset.document_success,
          title: kPaymentLinkSuccessMsgTitle,
          description: ""),
    ));
  }

  void _getContactNumberText() {
    ptpEntity?.contactNumberText = ptpEntity?.selectedPhoneIndex != -1
        ? (ptpEntity
            ?.allocatedAccountEntity
            ?.contactNumberList?[ptpEntity?.selectedPhoneIndex ?? 0]
            .phoneNumber)
        : "";
  }

  bool validateContact() {
    return ptpEntity?.selectedPhoneIndex == -1 ? false : true;
  }
}
