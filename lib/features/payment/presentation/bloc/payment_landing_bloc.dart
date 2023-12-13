import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../network/network_service.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "../../../account_details/data/model/account_details_request_model.dart";
<<<<<<< HEAD
=======
import "../../../allocated_accounts/domain/entities/allocated_account_entity.dart";
>>>>>>> payment_mahesh
import "../../data/datasource/remote/collect_payment_api.dart";
import "../../data/repository_impl/payment_repository_impl.dart";
import "../../domain/entities/payment_hpa_search_entity.dart";
import "../../domain/repositories/payment_repository.dart";

part 'payment_landing_event.dart';

part 'payment_landing_state.dart';

class PaymentLandingBloc extends Bloc<PaymentEvent, PaymentDataState> {
  late PaymentRepository paymentRepository;

  PaymentLandingBloc({PaymentRepository? paymentRepository})
      : super(PaymentDataState()) {
    this.paymentRepository = paymentRepository ??
        PaymentRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
<<<<<<< HEAD
            paymentApi: CollectPaymentApi(CollectionNetworkClient().dio),
=======
            // paymentApi: CollectPaymentApi(CollectionNetworkClient().dio),
>>>>>>> payment_mahesh
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));

    on<HpaNumberSearchEvent>(_getAccountDetails);
  }

  FutureOr<void> _getAccountDetails(
      HpaNumberSearchEvent event, Emitter<PaymentDataState> emit) async {
    final Result<PaymentHpaSearchEntity> result =
        await paymentRepository.searchHpaNumber(
            hpaNumber: event.accountDetailsRequestModel?.hpaNumber);
    if (result is Success<PaymentHpaSearchEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      handleAccountDetailsFailure(emit, result as Fail,
          event.accountDetailsRequestModel?.hpaNumber ?? "");
    }
  }

  void handleAccountDetailsSuccess(Emitter<PaymentDataState> emit,
      PaymentHpaSearchEntity paymentHpaSearchEntity) {
    PaymentDataState paymentDataState =
        PaymentDataState(paymentHpaSearchEntity: paymentHpaSearchEntity);
    emit(paymentDataState);
  }

  void handleAccountDetailsFailure(
      Emitter<PaymentDataState> emit, Fail failure, String searchedHpaNumber) {
    // var counter = state.showMessageCounter;
    //TODO: This need to uncomment for showing Hpa Search Not Record found view
    // if (failure.errorCode == "") {
    //   emit(RecordPtpDataState(
    //     key: stateKey ?? UniqueKey(),
    //     noRecordFound: true,
    //     searchedHpaNumber: searchedHpaNumber,
    //   ));
    // } else {
    //   emit(state.copyWith(
    //     noRecordFound: false,
    //     key: stateKey ?? UniqueKey(),
    //     showMessage: failure.errorMessage,
    //     // showMessageCounter: (counter + 1),
    //   ));
    // }

    emit(PaymentDataState(
      noRecordFound: false,
      showMessage: failure.errorMessage,
    ));
  }
}
