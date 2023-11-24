import 'dart:async';
import "dart:convert";
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import "package:flutter/cupertino.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/ptp_mom/data/model/record_ptp_mom_req_model.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:fos_collection/network/network_service.dart";
import "package:image_picker/image_picker.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../../allocated_accountsync/data/repository_impl/ptp_mom_master_data_repository_impl.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "../../data/datasource/remote/record_ptp_mom_api.dart";
import "../../data/model/record_ptp_mom_response_model.dart";
import "../../data/repository_impl/record_ptp_mom_repository_impl.dart";
import "../../domain/entities/record_ptp_mom_entity.dart";
import "../../domain/repositories/record_ptp_mom_repository.dart";

part 'record_ptp_mom_event.dart';

part 'record_ptp_mom_state.dart';

class RecordPtpMomAlert {
  final bool isSuccess;
  final String title;
  final String description;

  const RecordPtpMomAlert(this.isSuccess, this.title, this.description);
}

class RecordPtpMomBloc extends Bloc<RecordPtpMomEvent, PtpMomFieldChangeState> {
  late RecordPtpMomRepository recordPtpMomRepository;
  late PTPMOMMasterDataRepository masterDataRepository;

  RecordPtpMomEntity recordPtpMomEntity = RecordPtpMomEntity();
  PtpMomFieldError? fieldError;
  bool isSubmitEnable = false;

  RecordPtpMomBloc({
    RecordPtpMomRepository? recordPtpMomRepository,
    HpaNumberEntity? hpaNumberSearchEntity,
    PTPMOMMasterDataRepository? masterDataRepositoryObj,
  }) : super(PtpMomFieldChangeState()) {
    if (hpaNumberSearchEntity != null) {
      recordPtpMomEntity.hpaNumberEntity = hpaNumberSearchEntity;
      recordPtpMomEntity.contactEntities =
          hpaNumberSearchEntity.contactNumberEntity ?? [];
      recordPtpMomEntity.addressEntities =
          hpaNumberSearchEntity.contactAddressEntity ?? [];
    }
    masterDataRepository =
        masterDataRepositoryObj ?? PTPMOMMasterDataRepositoryImpl();
    this.recordPtpMomRepository = recordPtpMomRepository ??
        RecordPtpMomRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            recordPtpMomApi: RecordPtpMomApi(CollectionNetworkClient().dio),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    on<PtpMomMasterDataEvent>(_getMasterData);
    on<OnSearchIconTapEvent>(_getAccountDetails);
    on<PtpMomFieldChangeEvent>(_getFieldChange);
    on<PtpMomSubmitFieldEvent>(_submitButtonClicked);
  }

  FutureOr<void> _getMasterData(
      PtpMomMasterDataEvent event, Emitter<PtpMomFieldChangeState> emit) async {
    emit(state.copyWith(showLoader: true));
    Result<dynamic> result = await masterDataRepository.fetchPtpMomMasterData();
    if (result is Success<PTPMOMMasterDataOfflineEntity>) {
      recordPtpMomEntity.modeOfContact = [kCall, kVisit];
      recordPtpMomEntity.selectModeOfContact = "";
      recordPtpMomEntity.haveYouSeenVehicleOptions = [kYes, kNo];
      recordPtpMomEntity.selectedVehicleSeenOption = "";
      recordPtpMomEntity.dispositionEntities =
          result.data.dispositionDataEntity ?? [];
      _updateUIBasedOnFields(emit);
    } else if (result is Fail) {}

    Result<dynamic> configurationDataResult =
        await masterDataRepository.fetchPtpMomConfigurationsData();
    if (configurationDataResult is Success<PTPMOMConfigCollectionsDataEntity>) {
      recordPtpMomEntity.personContactedEntities =
          configurationDataResult.data.personContactedDataEntity ?? [];
      recordPtpMomEntity.vehicleWithEntities =
          configurationDataResult.data.vehicleWithDataEntity ?? [];
      recordPtpMomEntity.proofOfVisitEntities =
          configurationDataResult.data.proofOfVisitDataEntity ?? [];
      _updateUIBasedOnFields(emit);
    } else if (result is Fail) {}
  }

  FutureOr<void> _getAccountDetails(
      OnSearchIconTapEvent event, Emitter<PtpMomFieldChangeState> emit) async {
    final Result<HpaNumberEntity> result =
        await recordPtpMomRepository.searchAccountDetailsHpaNumber(
            hpaNumber: event.accountDetailsRequestModel?.hpaNumber);
    if (result is Success<HpaNumberEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  void handleAccountDetailsFailure(
      Emitter<PtpMomFieldChangeState> emit, Fail failure) {
    var counter = state.showMessageCounter;
    emit(state.copyWith(
        showMessage: failure.errorMessage, showMessageCounter: (counter + 1)));
  }

  void handleAccountDetailsSuccess(
      Emitter<PtpMomFieldChangeState> emit, HpaNumberEntity accEntity) {
    HpaNumberEntity entity = accEntity;
    recordPtpMomEntity.hpaNumberEntity = entity;
    if (entity.contactAddressEntity != null) {
      recordPtpMomEntity.addressEntities = entity.contactAddressEntity!;
    }
    if (entity.contactNumberEntity != null) {
      recordPtpMomEntity.contactEntities = entity.contactNumberEntity!;
    }
    _updateUIBasedOnFields(emit);
  }

  FutureOr<void> _getFieldChange(PtpMomFieldChangeEvent event,
      Emitter<PtpMomFieldChangeState> emit) async {
    switch (event.selectField) {
      case PtpMomFieldSelect.modeOfContact:
        recordPtpMomEntity.selectModeOfContact = event.selectModeOfContact;
        recordPtpMomEntity.selectDispositionEntity = null;
        break;
      case PtpMomFieldSelect.personContacted:
        recordPtpMomEntity.selectPersonContactedEntity =
            event.selectPersonContactedEntity;
        break;
      case PtpMomFieldSelect.disposition:
        recordPtpMomEntity.selectDispositionEntity =
            event.selectDispositionEntity;
        recordPtpMomEntity.selectSubDispositionEntity = null;
        break;
      case PtpMomFieldSelect.subDisposition:
        recordPtpMomEntity.selectSubDispositionEntity =
            event.selectSubDispositionEntity;
        break;
      case PtpMomFieldSelect.amount:
        recordPtpMomEntity.amount = event.amount;
        break;
      case PtpMomFieldSelect.haveSeenInsuranceClaimForm:
        recordPtpMomEntity.selectedInsuranceClaimFormOption =
            event.selectHaveSeenInsuranceFormOption;
        break;
      case PtpMomFieldSelect.insuranceClaimFormImages:
        recordPtpMomEntity.selectedInsuranceClaimFormImages =
            event.selectedInsuranceClaimFormImages ?? [];
        break;
      case PtpMomFieldSelect.haveYouSeenFIR:
        recordPtpMomEntity.selectedHaveSeenFIROption =
            event.selectHaveYouSeenFIROption;
        break;
      case PtpMomFieldSelect.firImages:
        recordPtpMomEntity.selectedFIRImages = event.selectedFIRImages ?? [];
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
      case PtpMomFieldSelect.vehicleWith:
        recordPtpMomEntity.selectVehicleWithEntity = event.selectVehicleEntity;
        break;
      case PtpMomFieldSelect.vehicleImages:
        recordPtpMomEntity.selectedVehicleImages =
            event.selectedVehicleImages ?? [];
        break;
      case PtpMomFieldSelect.deathCertificateImages:
        recordPtpMomEntity.selectedDeathCertificateImages =
            event.selectedDeathCertificateImages ?? [];
        break;
      case PtpMomFieldSelect.proofOfVisit:
        recordPtpMomEntity.selectProofOfVisitEntity =
            event.selectProofOfVisitEntity;
        break;
      case PtpMomFieldSelect.comments:
        recordPtpMomEntity.comments = event.comments;
        break;
      case PtpMomFieldSelect.mentionText:
        recordPtpMomEntity.mentionText = event.mentionText;
        break;
      case PtpMomFieldSelect.proofIfImages:
        recordPtpMomEntity.selectedProofOfImages =
            event.selectedProofOfImages ?? [];
        break;
      case PtpMomFieldSelect.supervisorVisit:
        recordPtpMomEntity.isRequestForSupervisorVisit =
            event.isSupervisorVisit;
        break;
      default:
        return;
    }

    _updateUIBasedOnFields(emit);
  }

  FutureOr<void> _submitButtonClicked(PtpMomSubmitFieldEvent event,
      Emitter<PtpMomFieldChangeState> emit) async {
    PtpMomWhichForm? whichCase = recordPtpMomEntity.whichFormCase();
    RecordPtpMomRequestModel recordPtpMomRequestModel =
        RecordPtpMomRequestModel(
      hpaNo: recordPtpMomEntity.hpaNumberEntity?.hpaNumber ?? "",
      contactMode: recordPtpMomEntity.selectModeOfContact.toString(),
      disposition: recordPtpMomEntity.selectDispositionEntity?.name ?? "",
      actionCode: recordPtpMomEntity.selectDispositionEntity?.actionCode ?? "",
    );
    switch (whichCase) {
      case PtpMomWhichForm.promiseToPayCall:
        recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
        recordPtpMomRequestModel.time = recordPtpMomEntity.time;
        recordPtpMomRequestModel.address =
            recordPtpMomEntity.selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        break;
      case PtpMomWhichForm.promiseToPayWalkInBranchCall:
        recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        break;
      case PtpMomWhichForm.followupCall:
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        recordPtpMomRequestModel.contactNo =
            recordPtpMomEntity.selectContactEntity?.phoneNumber;
        break;
      case PtpMomWhichForm.promiseToPayVisit:
        recordPtpMomRequestModel.personContacted =
            recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
        recordPtpMomRequestModel.time = recordPtpMomEntity.time;
        recordPtpMomRequestModel.address =
            recordPtpMomEntity.selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
        recordPtpMomRequestModel.vehicleIsWith =
            recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
        recordPtpMomRequestModel.vehicleImage =
            CommonUtils.convertImagesToBase64(
                recordPtpMomEntity.selectedVehicleImages);
        break;
      case PtpMomWhichForm.promiseToPayWalkInBranchVisit:
        recordPtpMomRequestModel.personContacted =
            recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
        recordPtpMomRequestModel.vehicleIsWith =
            recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
        recordPtpMomRequestModel.vehicleImage =
            CommonUtils.convertImagesToBase64(
                recordPtpMomEntity.selectedVehicleImages);
        break;
      case PtpMomWhichForm.followupVisit:
        recordPtpMomRequestModel.personContacted =
            recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.address =
            recordPtpMomEntity.selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
        recordPtpMomRequestModel.vehicleIsWith =
            recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
        recordPtpMomRequestModel.vehicleImage =
            CommonUtils.convertImagesToBase64(
                recordPtpMomEntity.selectedVehicleImages);
        break;
      case PtpMomWhichForm.willNotPayCall:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        break;
      case PtpMomWhichForm.willNotPayVisit:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.personContacted =
            recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes
              ? true
              : false;
          if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
              recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
            recordPtpMomRequestModel.insuranceClaimFormImage =
                CommonUtils.convertImagesToBase64(
                    recordPtpMomEntity.selectedInsuranceClaimFormImages);
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          recordPtpMomEntity.selectedHaveSeenFIROption == kYes ? true : false;
          if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
              recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
            recordPtpMomRequestModel.fir = CommonUtils.convertImagesToBase64(
                recordPtpMomEntity.selectedFIRImages);
          }
        }
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
            recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
          recordPtpMomRequestModel.vehicleImage =
              CommonUtils.convertImagesToBase64(
                  recordPtpMomEntity.selectedVehicleImages);
        }
        recordPtpMomRequestModel.vehicleIsWith =
            recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";

        break;
      case PtpMomWhichForm.canNotPayVisit:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.personContacted =
            recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes
              ? true
              : false;
          if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
              recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
            recordPtpMomRequestModel.insuranceClaimFormImage =
                CommonUtils.convertImagesToBase64(
                    recordPtpMomEntity.selectedInsuranceClaimFormImages);
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          recordPtpMomEntity.selectedHaveSeenFIROption == kYes ? true : false;
          if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
              recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
            recordPtpMomRequestModel.fir = CommonUtils.convertImagesToBase64(
                recordPtpMomEntity.selectedFIRImages);
          }
        }
        if (recordPtpMomEntity.selectedVehicleSeenOption == kYes) {
          recordPtpMomRequestModel.vehicleImage =
              CommonUtils.convertImagesToBase64(
                  recordPtpMomEntity.selectedVehicleImages);
          recordPtpMomRequestModel.vehicleIsWith =
              recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kCustomerExpired) {
          if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
            recordPtpMomRequestModel.deathCertificateImage =
                CommonUtils.convertImagesToBase64(
                    recordPtpMomEntity.selectedDeathCertificateImages);
          }
        }
        break;
      case PtpMomWhichForm.canNotPayCall:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kCustomerExpired) {
          if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
            recordPtpMomRequestModel.deathCertificateImage =
                CommonUtils.convertImagesToBase64(
                    recordPtpMomEntity.selectedDeathCertificateImages);
          }
        }
        break;
      case PtpMomWhichForm.customerNonContactableCall:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.contactNo =
            recordPtpMomEntity.selectContactEntity?.phoneNumber;
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        break;
      case PtpMomWhichForm.customerNonContactableVisit:
        recordPtpMomRequestModel.personContacted =
            recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.address =
            recordPtpMomEntity.selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kDoorLocked) {
          recordPtpMomRequestModel.visitTypeProof =
              recordPtpMomEntity.selectProofOfVisitEntity?.name ?? "";
          if (recordPtpMomEntity.selectProofOfVisitEntity?.name == kOther) {
            recordPtpMomRequestModel.comments =
                recordPtpMomEntity.selectProofOfVisitEntity?.name ?? "";
          }
          recordPtpMomRequestModel.imageProof =
              CommonUtils.convertImagesToBase64(
                  recordPtpMomEntity.selectedProofOfImages);
          recordPtpMomRequestModel.isVehicleSeen =
              recordPtpMomEntity.selectedVehicleSeenOption == kYes
                  ? true
                  : false;
          if (recordPtpMomEntity.selectedVehicleSeenOption == kYes) {
            recordPtpMomRequestModel.vehicleIsWith =
                recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
            recordPtpMomRequestModel.vehicleImage =
                CommonUtils.convertImagesToBase64(
                    recordPtpMomEntity.selectedVehicleImages);
          }
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerNotAvailableAddress ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerOutOFStation ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable) {
          recordPtpMomRequestModel.isVehicleSeen =
              recordPtpMomEntity.selectedVehicleSeenOption == kYes
                  ? true
                  : false;
          if (recordPtpMomEntity.selectedVehicleSeenOption == kYes) {
            recordPtpMomRequestModel.vehicleIsWith =
                recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
            recordPtpMomRequestModel.vehicleImage =
                CommonUtils.convertImagesToBase64(
                    recordPtpMomEntity.selectedVehicleImages);
          }
        }
        //TODO: Need to add Request for Supervisor Value
        break;
      default:
        break;
    }
    debugPrint(jsonEncode(recordPtpMomRequestModel.toJson()));

    emit(getCurrentFieldState(showLoader: true));
    final Result<RecordPtpMomResponseModel> result =
        await recordPtpMomRepository.recordPtpMom(
            recordPtpMomRequestModel: recordPtpMomRequestModel);
    if (result is Success<RecordPtpMomResponseModel>) {
      handleRecordPtpSuccess(emit, result);
    } else if (result is Fail) {
      handleRecordPtpMomFailure(emit, result as Fail);
    }
  }

  void handleRecordPtpMomFailure(
      Emitter<PtpMomFieldChangeState> emit, Fail result) {
    emit(getCurrentFieldState(
      showLoader: false,
      recordPtpMomAlert:
          RecordPtpMomAlert(false, kPtpFailure, result.errorMessage ?? ""),
    ));
  }

  void handleRecordPtpSuccess(Emitter<PtpMomFieldChangeState> emit,
      Success<RecordPtpMomResponseModel> result) {
    Map<String, dynamic> map = _getDialogData(
        recordPtpMomEntity.selectDispositionEntity?.name,
        recordPtpMomEntity.date);

    emit(getCurrentFieldState(
      showLoader: false,
      recordPtpMomAlert: RecordPtpMomAlert(true, map[kTitle], map[kDesc]),
    ));
  }

  Map<String, dynamic> _getDialogData(
      String? dispositionName, DateTime? selectedDate) {
    String? selectedDateString =
        DateTimeHelper.changeDateFormatRecordPtpPopup(selectedDate);
    Map<String, dynamic> dialogDetailsMap = {};
    switch (dispositionName) {
      case kPromiseToPay:
        dialogDetailsMap = {
          kTitle: kPtpSuccessMsgTitle,
          kDesc: "PTP scheduled for\n$selectedDateString"
        };
        return dialogDetailsMap;
      case kPromiseToPayBranch:
        dialogDetailsMap = {
          kTitle: kPtpBranchSuccessMsgTitle,
          kDesc: "PTP scheduled for\n$selectedDateString"
        };
        return dialogDetailsMap;
      case kFollowUp:
        dialogDetailsMap = {
          kTitle: kFollowUpSuccessMsgTitle,
          kDesc: "Follow up scheduled for\n$selectedDateString"
        };
        return dialogDetailsMap;
      case kCanNotPay:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
      case kWillNotPay:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
      case kCustomerNonContactble:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
      default:
        dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
        return dialogDetailsMap;
    }
  }

  void _updateUIBasedOnFields(Emitter<PtpMomFieldChangeState> emit) {
    bool isValid = validateFields();
    String? error = fieldError?.getError();
    isSubmitEnable = isValid;
    emit(getCurrentFieldState());
  }

  bool validateAmount() {
    if (recordPtpMomEntity.amount == null || recordPtpMomEntity.amount == 0) {
      fieldError?.amount = kAmountCanNotEmpty;
      return false;
    }
    return true;
  }

  bool validatePTPDate() {
    if (recordPtpMomEntity.date == null) {
      return false;
    }
    return true;
  }

  bool validateTime() {
    if (recordPtpMomEntity.time?.isEmpty ?? true) {
      return false;
    }
    return true;
  }

  bool validateAddress() {
    if (recordPtpMomEntity.selectAddressEntity == null) {
      return false;
    }
    return true;
  }

  bool validateContact() {
    if (recordPtpMomEntity.selectContactEntity == null) {
      return false;
    }
    return true;
  }

  bool validateSubDisposition() {
    if (recordPtpMomEntity.selectDispositionEntity == null) {
      return false;
    }
    return true;
  }

  bool validateProofOfVisit() {
    if (recordPtpMomEntity.selectProofOfVisitEntity == null) {
      return false;
    }
    return true;
  }

  bool validateMentionText() {
    if (recordPtpMomEntity.selectProofOfVisitEntity?.name == kOther &&
        recordPtpMomEntity.mentionText != null &&
        recordPtpMomEntity.mentionText?.isNotEmpty == true) {
      return true;
    } else if (recordPtpMomEntity.selectProofOfVisitEntity?.name != kOther) {
      return true;
    }
    return false;
  }

  bool validateHaveYouSeenTheVehicle() {
    if (recordPtpMomEntity.selectedVehicleSeenOption == null) {
      return false;
    }
    return true;
  }

  bool validateHaveInsuranceClaimForm() {
    if (recordPtpMomEntity.selectedInsuranceClaimFormOption == null) {
      return false;
    }
    return true;
  }

  bool validateHaveYouSeenFIR() {
    if (recordPtpMomEntity.selectedHaveSeenFIROption == null) {
      return false;
    }
    return true;
  }

  bool validateInsuranceClaimFormImagesWith() {
    if (recordPtpMomEntity.selectedInsuranceClaimFormOption?.isEmpty ?? true) {
      return false;
    } else if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
        (recordPtpMomEntity.selectedInsuranceClaimFormImages.isEmpty)) {
      return false;
    }
    return true;
  }

  bool validateVehicleWith() {
    if (recordPtpMomEntity.selectedVehicleSeenOption?.isEmpty ?? true) {
      return false;
    } else if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
        (recordPtpMomEntity.selectVehicleWithEntity == null)) {
      return false;
    }
    return true;
  }

  bool validateInsurancePending() {
    //TODO: Super Visor Visit need to implement
    bool isSubDispositionValid = validateSubDisposition();
    bool isHaveYouSeenInsuranceClaimFormValid =
        validateHaveInsuranceClaimForm();
    bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
    if (!isHaveYouSeenInsuranceClaimFormValid &&
        !isHaveYouSeenTheVehicleValid) {
      return isSubDispositionValid &&
          isHaveYouSeenInsuranceClaimFormValid &&
          isHaveYouSeenTheVehicleValid;
    } else if (isHaveYouSeenInsuranceClaimFormValid &&
        !isHaveYouSeenTheVehicleValid) {
      bool isInsuranceClaimImagesValid = validateInsuranceClaimFormImagesWith();
      return isSubDispositionValid &&
          isHaveYouSeenInsuranceClaimFormValid &&
          isInsuranceClaimImagesValid &&
          isHaveYouSeenTheVehicleValid;
    } else if (!isHaveYouSeenInsuranceClaimFormValid &&
        isHaveYouSeenTheVehicleValid) {
      bool isVehicleValid = validateVehicleWith();
      return isSubDispositionValid &&
          isHaveYouSeenInsuranceClaimFormValid &&
          isHaveYouSeenTheVehicleValid &&
          isVehicleValid;
    } else if (isHaveYouSeenInsuranceClaimFormValid &&
        isHaveYouSeenTheVehicleValid) {
      bool isInsuranceClaimImagesValid = validateInsuranceClaimFormImagesWith();
      bool isVehicleValid = validateVehicleWith();
      return isSubDispositionValid &&
          isHaveYouSeenInsuranceClaimFormValid &&
          isHaveYouSeenTheVehicleValid &&
          isVehicleValid &&
          isInsuranceClaimImagesValid;
    }
    return false;
  }

  bool validateVehicleTheftStolen() {
    //TODO: Super Visor Visit need to implement
    bool isSubDispositionValid = validateSubDisposition();
    bool isHaveYouSeenFIRValid = validateHaveYouSeenFIR();
    return isSubDispositionValid && isHaveYouSeenFIRValid;
  }

  bool validationsForDoorLocked() {
    bool isSubDispositionValid = validateSubDisposition();
    bool isAddressValid = validateAddress();
    bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
    bool isProofOfVisitValid = validateProofOfVisit();
    bool isValidMentionText = validateMentionText();
    bool isValidImageProof = validateProofOfImage();
    if (isHaveYouSeenTheVehicleValid) {
      bool isVehicleValid = validateVehicleWith();
      return isSubDispositionValid &&
          isAddressValid &&
          isProofOfVisitValid &&
          isValidMentionText &&
          isValidImageProof &&
          isVehicleValid;
    }
    return isSubDispositionValid &&
        isAddressValid &&
        isProofOfVisitValid &&
        isValidMentionText &&
        isValidImageProof &&
        isHaveYouSeenTheVehicleValid;
  }

  bool validateProofOfImage() {
    if (recordPtpMomEntity.selectedProofOfImages.isEmpty) {
      return false;
    } else {
      return true;
    }
  }

  bool validatePromisePayVisit() {
    bool isAmountValid = validateAmount();
    bool isDateValid = validatePTPDate();
    bool isAddressValid = validateAddress();
    if ((state.selectModeOfContact == kVisit &&
            state.selectDispositionEntity?.name == kPromiseToPay &&
            state.hpaNumberEntity?.contractStatus == kDL) ||
        (state.selectModeOfContact == kVisit &&
            state.selectDispositionEntity?.name == kPromiseToPay &&
            (state.hpaNumberEntity?.repoStatus ==
                    kRepossessionAndPoliceIntimation ||
                state.hpaNumberEntity?.repoStatus ==
                    kRepossessionPostIntimationToCustomer ||
                state.hpaNumberEntity?.repoStatus ==
                    kRepossessionVehicleDisposed ||
                state.hpaNumberEntity?.repoStatus ==
                    kSurrenderRepossessionAndPoliceIntimation ||
                state.hpaNumberEntity?.repoStatus ==
                    kSurrenderPostIntimationToCustomer ||
                state.hpaNumberEntity?.repoStatus ==
                    kSurrenderVehicleDisposed))) {
      return isAmountValid && isDateValid && isAddressValid;
    } else {
      bool isVehicleValid = validateVehicleWith();
      return isAmountValid && isDateValid && isAddressValid && isVehicleValid;
    }
  }

  bool validateFields() {
    // Validation for showing error below.
    fieldError = PtpMomFieldError();

    PtpMomWhichForm? whichCase = recordPtpMomEntity.whichFormCase();
    switch (whichCase) {
      case PtpMomWhichForm.promiseToPayCall:
        bool isAmountValid = validateAmount();
        bool isDateValid = validatePTPDate();
        bool isAddressValid = validateAddress();
        return isAmountValid && isDateValid && isAddressValid;
      case PtpMomWhichForm.promiseToPayWalkInBranchCall:
        bool isAmountValid = validateAmount();
        bool isDateValid = validatePTPDate();
        bool isAddressValid = validateAddress();
        return isAmountValid && isDateValid && isAddressValid;
      case PtpMomWhichForm.followupCall:
        bool isDateValid = validatePTPDate();
        bool isContactValid = validateContact();
        return isDateValid && isContactValid;
      case PtpMomWhichForm.promiseToPayVisit:
        return validatePromisePayVisit();
      case PtpMomWhichForm.promiseToPayWalkInBranchVisit:
        bool isAmountValid = validateAmount();
        bool isDateValid = validatePTPDate();
        bool isAddressValid = validateAddress();
        bool isVehicleValid = validateVehicleWith();
        return isAmountValid && isDateValid && isAddressValid && isVehicleValid;
      case PtpMomWhichForm.followupVisit:
        bool isAddressValid = validateAddress();
        bool isVehicleValid = validateVehicleWith();
        return isAddressValid && isVehicleValid;
      case PtpMomWhichForm.customerNonContactableCall:
        bool isSubDispositionValid = validateSubDisposition();
        bool isContactValid = validateContact();
        return isSubDispositionValid && isContactValid;
      case PtpMomWhichForm.customerNonContactableVisit:
        bool isSubDispositionValid = validateSubDisposition();
        bool isAddressValid = validateAddress();
        bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerShifted ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kAddressNotFoundText ||
            recordPtpMomEntity.selectSubDispositionEntity?.name ==
                kCustomerAndVehicleNotTraceable) {
          return isSubDispositionValid && isAddressValid;
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kDoorLocked) {
          return validationsForDoorLocked();
        }
        if (isHaveYouSeenTheVehicleValid) {
          bool isVehicleValid = validateVehicleWith();
          return isSubDispositionValid && isAddressValid && isVehicleValid;
        }
        return isSubDispositionValid && isAddressValid;
      case PtpMomWhichForm.canNotPayCall:
        bool isSubDispositionValid = validateSubDisposition();
        return isSubDispositionValid;
      case PtpMomWhichForm.willNotPayCall:
        bool isSubDispositionValid = validateSubDisposition();
        return isSubDispositionValid;
      case PtpMomWhichForm.canNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          return validateInsurancePending();
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          return validateVehicleTheftStolen();
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleSeized) {
          bool isSubDispositionValid = validateSubDisposition();
          return isSubDispositionValid;
        } else {
          //TODO: Super Visor Visit need to implement
          bool isSubDispositionValid = validateSubDisposition();
          bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
          if (isHaveYouSeenTheVehicleValid) {
            bool isVehicleValid = validateVehicleWith();
            return isSubDispositionValid &&
                isHaveYouSeenTheVehicleValid &&
                isVehicleValid;
          }
          return isSubDispositionValid && isHaveYouSeenTheVehicleValid;
        }
      case PtpMomWhichForm.willNotPayVisit:
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kInsuranceClaimPending) {
          return validateInsurancePending();
        } else if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleTheftStolen) {
          return validateVehicleTheftStolen();
        }
        if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
            kVehicleSeized) {
          bool isSubDispositionValid = validateSubDisposition();
          return isSubDispositionValid;
        } else {
          //TODO: Super Visor Visit need to implement
          bool isSubDispositionValid = validateSubDisposition();
          bool isHaveYouSeenTheVehicleValid = validateHaveYouSeenTheVehicle();
          if (isHaveYouSeenTheVehicleValid) {
            bool isVehicleValid = validateVehicleWith();
            return isSubDispositionValid &&
                isHaveYouSeenTheVehicleValid &&
                isVehicleValid;
          }
          return isSubDispositionValid && isHaveYouSeenTheVehicleValid;
        }
      default:
        break;
    }
    return false;
  }

  PtpMomFieldChangeState getCurrentFieldState({
    String? showMessage,
    bool? showLoader = false,
    RecordPtpMomAlert? recordPtpMomAlert,
  }) {
    return PtpMomFieldChangeState(
      hpaNumberEntity: recordPtpMomEntity.hpaNumberEntity,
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
                  "",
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
      addressEntities: recordPtpMomEntity.addressEntities,
      selectAddressEntity: recordPtpMomEntity.selectAddressEntity,
      contactEntities: recordPtpMomEntity.contactEntities,
      selectContactEntity: recordPtpMomEntity.selectContactEntity,
      comments: recordPtpMomEntity.comments,
      mentionText: recordPtpMomEntity.mentionText,
      haveYouSeenVehicleOptions: recordPtpMomEntity.haveYouSeenVehicleOptions,
      selectedSeenInsuranceClaimOption:
          recordPtpMomEntity.selectedInsuranceClaimFormOption,
      selectedVehicleSeenOption: recordPtpMomEntity.selectedVehicleSeenOption,
      selectedSeenFIROption: recordPtpMomEntity.selectedHaveSeenFIROption,
      vehicleWithEntities: recordPtpMomEntity.vehicleWithEntities,
      selectVehicleWithEntity: recordPtpMomEntity.selectVehicleWithEntity,
      proofOfVisitEntities: recordPtpMomEntity.proofOfVisitEntities,
      selectProofOfVisitEntity: recordPtpMomEntity.selectProofOfVisitEntity,
      selectedVehicleImages: recordPtpMomEntity.selectedVehicleImages,
      selectedDeathCertificateImages:
          recordPtpMomEntity.selectedDeathCertificateImages,
      selectedInsuranceClaimFormImages:
          recordPtpMomEntity.selectedInsuranceClaimFormImages,
      selectedProofOfImages: recordPtpMomEntity.selectedProofOfImages,
      selectedFIRImages: recordPtpMomEntity.selectedFIRImages,
      fieldError: fieldError,
      isRequestForSupervisorVisit:
          recordPtpMomEntity.isRequestForSupervisorVisit,
      isSubmitEnable: isSubmitEnable,
      showMessage: showMessage,
      showLoader: showLoader,
      recordPtpMomAlert: recordPtpMomAlert,
    );
  }
}

class PtpMomFieldError {
  String? amount;

  String? getError() {
    return amount;
  }
}
