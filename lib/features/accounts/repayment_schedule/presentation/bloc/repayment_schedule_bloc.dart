import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/repayment_schedule_api.dart";
import "../../data/model/repayment_schedule_request_model.dart";
import "../../data/repository_impl/repayment_schedule_repository_impl.dart";
import "../../domain/entities/repayment_schedule_list_entity.dart";
import "../../domain/repositories/repayment_schedule_repository.dart";

part "repayment_schedule_data_state.dart";

part "repayment_schedule_event.dart";

class RepaymentScheduleBloc
    extends Bloc<RepaymentScheduleEvent, RepaymentScheduleDataState> {
  late RepaymentScheduleRepository repaymentScheduleRepository;
  late String hpaNumber;

  RepaymentScheduleBloc({
    RepaymentScheduleRepository? repaymentScheduleRepo,
  }) : super(RepaymentScheduleDataState(
          status: RepaymentScheduleStatus.initial,
        )) {
    repaymentScheduleRepository = repaymentScheduleRepo ??
        RepaymentScheduleRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            repaymentScheduleApi:
                RepaymentScheduleApi(CollectionNetworkClient().dio));

    on<GetRepaymentScheduleEvent>(_getRepaymentScheduleDetails);
  }

  FutureOr<void> _getRepaymentScheduleDetails(GetRepaymentScheduleEvent event,
      Emitter<RepaymentScheduleDataState> emit) async {
    emit(state.copyWith(
      status: RepaymentScheduleStatus.loading,
    ));
    hpaNumber = event.repaymentScheduleRequestModel.hpaNumber;
    final Result<RepaymentScheduleListEntity> result =
        await repaymentScheduleRepository.fetchRepaymentSchedule(
            repaymentScheduleRequestModel: event.repaymentScheduleRequestModel);

    if (result is Success<RepaymentScheduleListEntity>) {
      _handleRepaymentScheduleSuccess(
        emit: emit,
        repaymentScheduleEntity: result.data,
      );
    } else if (result is Fail) {
      _handleAccountDetailsFailure(
        emit: emit,
        failure: result as Fail,
      );
    }
  }

  void _handleAccountDetailsFailure({
    required Emitter<RepaymentScheduleDataState> emit,
    required Fail failure,
  }) {
    emit(state.copyWith(
      errorMessage: failure.errorMessage ?? "",
      status: RepaymentScheduleStatus.repaymentScheduleAPIFailure,
    ));
  }

  void _handleRepaymentScheduleSuccess(
      {required Emitter<RepaymentScheduleDataState> emit,
      required repaymentScheduleEntity}) {
    emit(state.copyWith(
      status: RepaymentScheduleStatus.repaymentScheduleAPISuccess,
      repaymentScheduleEntityList: repaymentScheduleEntity,
    ));
  }
}
