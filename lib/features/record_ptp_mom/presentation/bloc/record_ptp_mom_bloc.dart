import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/network/network_client.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

part 'record_ptp_mom_event.dart';

part 'record_ptp_mom_state.dart';

class RecordPtpMomBloc extends Bloc<RecordPtpMomEvent, RecordPtpMomState> {
  late AccountDetailsRepository accountDetailsRepository;
  AccountDetailsEntity? accountDetailsEntity;

  RecordPtpMomBloc([AccountDetailsRepository? accountDetailsRepo])
      : super(RecordPtpMomInitial()) {
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    on<OnSearchIconTapEvent>(_getAccountDetails);
  }

  FutureOr<void> _getAccountDetails(
      OnSearchIconTapEvent event, Emitter<RecordPtpMomState> emit) async {
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel: event.accountDetailsRequestModel);
    if (result is Success<AccountDetailsEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  void handleAccountDetailsFailure(
      Emitter<RecordPtpMomState> emit, Fail failure) {
    emit(RecordPtpAccountDetailsFailedState(failure.errorMessage ?? ""));
  }

  void handleAccountDetailsSuccess(
      Emitter<RecordPtpMomState> emit, AccountDetailsEntity accEntity) {
    AccountDetailsEntity entity = accEntity;
    var customerDetailsEntity = entity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList: customerDetailsEntity.getContactActionItems(
            isOffline: entity.isOffline ?? false));
    entity = entity.copyWith(
        customerDetailsEntity: customerDetailsEntity,
        accordionsEntity: entity.getAccordions(),
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs());
    accountDetailsEntity = entity;
    emit(RecordPtpAccountDetailsCompletedState(accountDetailsEntity: entity));
  }
}
