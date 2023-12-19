import "dart:async";

import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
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

  PaymentLinkBloc(
      {RecordPtpEntity? recordPtpMomEntity,
      RecordPtpRepository? recordPtpMomRepository})
      : super(PaymentLinkDataState()) {
    ptpEntity = recordPtpMomEntity;
    this.recordPtpMomRepository = recordPtpMomRepository ??
        RecordPtpMomRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            recordPtpMomApi: RecordPtpApi(CollectionNetworkClient().dio),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    on<InitialPaymentLinkEvent>(_initialSetup);
    on<PaymentLinkFieldChangeEvent>(_getFieldChange);
    on<PaymentLinkSubmitEvent>(_submitButtonClicked);
    on<PaymentLinkOverDueInfoTappedEvent>(_infoButtonClicked);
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

  FutureOr<void> _infoButtonClicked(
      PaymentLinkOverDueInfoTappedEvent event, Emitter<PaymentLinkDataState> emit) async {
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
          isSuccess: false,
          title: kPtpFailure,
          description: result.errorMessage ?? ""),
    ));
  }

  void handleRecordPtpSuccess(Emitter<PaymentLinkDataState> emit,
      Success<RecordPtpResponseModel> result) {
    emit(state.copyWith(
      showLoader: false,
      recordPtpMomAlert: RecordPtpAlert(
          isSuccess: true, title: kPaymentLinkSuccessMsgTitle, description: ""),
    ));
  }

  bool validateContact() {
    return ptpEntity?.selectContactEntity == null ? false : true;
  }
}
