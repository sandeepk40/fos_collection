import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/network/network_client.dart";
import "package:intl/intl.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../../allocated_accountsync/data/repository_impl/ptp_mom_master_data_repository_impl.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "../../domain/entities/record_ptp_mom_entity.dart";

part 'record_ptp_mom_event.dart';

part 'record_ptp_mom_state.dart';

class RecordPtpMomBloc extends Bloc<RecordPtpMomEvent, RecordPtpMomState> {
  late AccountDetailsRepository accountDetailsRepository;
  late PTPMOMMasterDataRepository masterDataRepository;

  late RecordPtpMomEntity recordPtpMomEntity;

  RecordPtpMomBloc(
      {AccountDetailsRepository? accountDetailsRepo,
      AccountDetailsEntity? accountDetailsEntityObj,
      PTPMOMMasterDataRepository? masterDataRepositoryObj})
      : super(RecordPtpMomInitial()) {
    recordPtpMomEntity = RecordPtpMomEntity();
    recordPtpMomEntity.accountDetailsEntity = accountDetailsEntityObj;
    masterDataRepository =
        masterDataRepositoryObj ?? PTPMOMMasterDataRepositoryImpl();
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    on<PtpMomMasterDataEvent>(_getMasterData);
    on<OnSearchIconTapEvent>(_getAccountDetails);
    on<PtpMomFieldChangeEvent>(_getFieldChange);
  }

  FutureOr<void> _getMasterData(
      PtpMomMasterDataEvent event, Emitter<RecordPtpMomState> emit) async {
    Result<dynamic> result = await masterDataRepository.fetchPtpMomMasterData();
    if (result is Success<PTPMOMMasterDataOfflineEntity>) {
      recordPtpMomEntity.modeOfContact = [kCall, kVisit];
      recordPtpMomEntity.selectModeOfContact = "";
      recordPtpMomEntity.haveYouSeenVehicleOptions = [kYes, kNo];
      recordPtpMomEntity.selectedVehicleSeenOption = "";
      recordPtpMomEntity.personContactedEntities =
          result.data?.personContactedDataEntity ?? [];
      recordPtpMomEntity.dispositionEntities =
          result.data?.dispositionDataEntity ?? [];
      recordPtpMomEntity.vehicleWithEntities =
          result.data?.vehicleWithDataEntity ?? [];

      _updateUIBasedOnFields(emit);
    } else if (result is Fail) {}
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
    recordPtpMomEntity.accountDetailsEntity = entity;

    _updateUIBasedOnFields(emit);
  }

  FutureOr<void> _getFieldChange(
      PtpMomFieldChangeEvent event, Emitter<RecordPtpMomState> emit) async {
    switch (event.selectField) {
      case PtpMomFieldSelect.modeOfContact:
        recordPtpMomEntity.selectModeOfContact = event.selectModeOfContact;
        break;
      case PtpMomFieldSelect.personContacted:
        recordPtpMomEntity.selectPersonContactedEntity =
            event.selectPersonContactedEntity;
        break;
      case PtpMomFieldSelect.vehicleWith:
        recordPtpMomEntity.selectVehicleWithEntity = event.selectVehicleEntity;
        break;
      case PtpMomFieldSelect.disposition:
        recordPtpMomEntity.selectDispositionEntity =
            event.selectDispositionEntity;
        break;
      case PtpMomFieldSelect.subDisposition:
        recordPtpMomEntity.selectSubDispositionEntity =
            event.selectSubDispositionEntity;
        break;
      case PtpMomFieldSelect.amount:
        recordPtpMomEntity.amount = event.amount;
        break;
      case PtpMomFieldSelect.date:
        if (event.date != null &&
            recordPtpMomEntity.date != null &&
            DateTimeHelper.isSameDay(event.date!, recordPtpMomEntity.date!)) {
          return;
        } else {
          recordPtpMomEntity.date = event.date;
          recordPtpMomEntity.time = null;
        }
        break;
      case PtpMomFieldSelect.time:
        // DateTime? date = recordPtpMomEntity.date;
        // DateTime? time;
        // try {
        //   time = DateFormat('hh:mm a').parse(event.time ?? "");
        // } catch(err) { /**/ }
        recordPtpMomEntity.time = event.time;
        break;
      case PtpMomFieldSelect.address:
        recordPtpMomEntity.selectAddressEntity = event.selectAddressEntity;
        break;
      case PtpMomFieldSelect.contact:
        recordPtpMomEntity.selectContactEntity = event.selectContactEntity;
        break;
      case PtpMomFieldSelect.haveYouSeen:
        recordPtpMomEntity.selectedVehicleSeenOption =
            event.selectHaveSeenOption;
        break;
      case PtpMomFieldSelect.comments:
        recordPtpMomEntity.comments = event.comments;
        return;
      default:
        return;
    }

    _updateUIBasedOnFields(emit);
  }

  void _updateUIBasedOnFields(Emitter<RecordPtpMomState> emit) {
    // Validation for showing error below.
    String? amountError;
    if (recordPtpMomEntity.amount == null) {
      amountError = "Please Enter Amount";
    } else if (recordPtpMomEntity.amount! > 500.0) {
      amountError = "PTP amt. cannot be more than overdue amt.";
    }
    emit(PtpMomFieldChangeState(
      accountDetailsEntity: recordPtpMomEntity.accountDetailsEntity,
      modeOfContact: recordPtpMomEntity.modeOfContact,
      selectModeOfContact: recordPtpMomEntity.selectModeOfContact,
      personContactedEntities: recordPtpMomEntity.personContactedEntities,
      selectPersonContactedEntity:
          recordPtpMomEntity.selectPersonContactedEntity,
      dispositionEntities: recordPtpMomEntity.dispositionEntities,
      selectDispositionEntity:
          (recordPtpMomEntity.selectPersonContactedEntity?.name == kNoContact)
              ? DispositionDataOfflineModelEntity(
                  kCustomerNonContactble,
                  recordPtpMomEntity.dispositionEntities
                      .map((e) => e.subDispositionDataEntity)
                      .expand((list) => list)
                      .toList())
              : recordPtpMomEntity.selectDispositionEntity,
      subDispositionEntities: recordPtpMomEntity.dispositionEntities
          .map((e) => e.subDispositionDataEntity)
          .expand((list) => list)
          .toList(),
      selectSubDispositionEntity: recordPtpMomEntity.selectSubDispositionEntity,
      amount: recordPtpMomEntity.amount,
      date: recordPtpMomEntity.date,
      time: recordPtpMomEntity.time,
      vehicleWithEntities: recordPtpMomEntity.vehicleWithEntities,
      selectVehicleWithEntity: recordPtpMomEntity.selectVehicleWithEntity,
      addressEntities: recordPtpMomEntity.getAddressList(),
      selectAddressEntity: recordPtpMomEntity.selectAddressEntity,
      contactEntities: recordPtpMomEntity.getContactsList(),
      selectContactEntity: recordPtpMomEntity.selectContactEntity,
      comments: recordPtpMomEntity.comments,
      amountError: amountError,
    ));
  }
}
