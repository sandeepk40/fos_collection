import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/ptp_mom/data/model/record_ptp_mom_req_model.dart";
import "package:fos_collection/features/ptp_mom/data/model/record_ptp_mom_response_model.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/record_ptp_mom_entity.dart";
import "package:fos_collection/features/ptp_mom/domain/repositories/record_ptp_mom_repository.dart";
import "package:fos_collection/features/ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRecordPtpMomRepository extends Mock
    implements RecordPtpMomRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockPTPMOMMasterDataRepository extends Mock
    implements PTPMOMMasterDataRepository {}

class FakeRecordPtpMomResponseData extends Fake
    implements RecordPtpMomResponseData {}

void main() {
  late MockRecordPtpMomRepository mockRecordPtpMomRepository;
  late RecordPtpMomBloc recordPtpMomBloc;
  late MockPTPMOMMasterDataRepository mockPTPMOMMasterDataRepository;

  List<DispositionDataOfflineModelEntity> dispositionDataEntity = [];
  List<ConfigurationsDataCommonEntity> personContactedDataEntity = [];
  List<ConfigurationsDataCommonEntity> vehicleWithDataEntity = [];
  List<ConfigurationsDataCommonEntity> proofOfVisitDataEntity = [];
  List<ContactAddressEntity> addressEntities = [];
  List<ContactNumberEntity> contactEntities = [];

  ContactAddressEntity contactAddressEntity = ContactAddressEntity();
  addressEntities.add(contactAddressEntity);
  ContactNumberEntity contactNumberEntity = ContactNumberEntity();
  contactEntities.add(contactNumberEntity);

  List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [];
  SubDispositionDataOfflineModelEntity subDispositionEntity =
      SubDispositionDataOfflineModelEntity("", "", "");
  subDispositionDataEntity.add(subDispositionEntity);
  DispositionDataOfflineModelEntity dispositionEntity =
      DispositionDataOfflineModelEntity("", "", subDispositionDataEntity);

  ConfigurationsDataCommonEntity personContactedEntity =
      ConfigurationsDataCommonEntity("");
  ConfigurationsDataCommonEntity selectProofOfVisitEntity =
      ConfigurationsDataCommonEntity("");
  dispositionDataEntity.add(dispositionEntity);
  personContactedDataEntity.add(personContactedEntity);
  vehicleWithDataEntity.add(personContactedEntity);
  proofOfVisitDataEntity.add(personContactedEntity);

  List<XFile> vehicleImages = [];
  List<XFile> selectedInsuranceClaimFormImages = [];
  List<XFile> selectedProofOfImages = [];
  List<XFile> selectedFIRImages = [];

  final double amount = 10.00;
  final DateTime date = DateTime.now();
  final String time = "10:00";
  final String selectHaveSeen = "";
  final String comments = "";
  final String selectModeOfContact = "";
  final String selectedVehicleSeenOption = "";
  List<String> modeOfContact = [kCall, kVisit];
  List<String> haveYouSeenVehicleOptions = [kYes, kNo];
  PtpMomFieldError fieldError = PtpMomFieldError();
  late RecordPtpMomRequestModel recordPtpMomRequestModel;
  final String success = "success";
  final String failure = "failure";
  final String hpaNumber = "123";
  final String mentionText = "";
  final String selectHaveSeenInsuranceFormOption = "";
  final String selectedHaveSeenFIROption = "";
  final bool isRequestForSupervisorVisit = false;
  HpaNumberEntity hpaNumberEntity = HpaNumberEntity(
      contactAddressEntity: addressEntities,
      contactNumberEntity: contactEntities);
  AccountDetailsRequestModel accountDetailsRequestModel =
      AccountDetailsRequestModel(hpaNumber: hpaNumber);
  RecordPtpMomAlert successRecordPtpMomAlert = RecordPtpMomAlert(
      true,
      "PTP recorded successfully.",
      "PTP scheduled for SEP 24 Jun 2023, Wednesday");

  RecordPtpMomAlert failureRecordPtpMomAlert = RecordPtpMomAlert(
      false,
      "PTP Failure.",
      "PTP scheduled for SEP 24 Jun 2023, Wednesday is Failure");

  setUp(() {
    registerFallbackValue(FakeRecordPtpMomResponseData());
    mockRecordPtpMomRepository = MockRecordPtpMomRepository();
    mockPTPMOMMasterDataRepository = MockPTPMOMMasterDataRepository();
    recordPtpMomBloc = RecordPtpMomBloc(
        recordPtpMomRepository: mockRecordPtpMomRepository,
        hpaNumberSearchEntity: hpaNumberEntity,
        masterDataRepositoryObj: mockPTPMOMMasterDataRepository);
    recordPtpMomBloc.recordPtpMomEntity = RecordPtpMomEntity();
    recordPtpMomBloc.recordPtpMomEntity.addressEntities = addressEntities;
    recordPtpMomBloc.recordPtpMomEntity.contactEntities = contactEntities;
    recordPtpMomBloc.recordPtpMomEntity.modeOfContact = modeOfContact;
    recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact =
        selectModeOfContact;
    recordPtpMomBloc.recordPtpMomEntity.haveYouSeenVehicleOptions =
        haveYouSeenVehicleOptions;
    recordPtpMomBloc.recordPtpMomEntity.selectedVehicleSeenOption =
        selectedVehicleSeenOption;
    recordPtpMomBloc.recordPtpMomEntity.dispositionEntities =
        dispositionDataEntity;
    recordPtpMomBloc.recordPtpMomEntity.subDispositionEntities =
        subDispositionDataEntity;
    recordPtpMomBloc.recordPtpMomEntity.contactEntities = contactEntities;
    recordPtpMomBloc.recordPtpMomEntity.vehicleWithEntities =
        vehicleWithDataEntity;
    recordPtpMomBloc.recordPtpMomEntity.selectedVehicleImages = vehicleImages;
    recordPtpMomBloc.recordPtpMomEntity.proofOfVisitEntities =
        proofOfVisitDataEntity;
    recordPtpMomBloc.recordPtpMomEntity.selectedInsuranceClaimFormImages =
        selectedInsuranceClaimFormImages;
    recordPtpMomBloc.recordPtpMomEntity.selectedProofOfImages =
        selectedProofOfImages;
    recordPtpMomBloc.recordPtpMomEntity.selectedFIRImages = selectedFIRImages;
    recordPtpMomBloc.recordPtpMomEntity.personContactedEntities =
        personContactedDataEntity;
  });

  tearDown(() {
    recordPtpMomBloc.close();
  });

  void setformData() {
    recordPtpMomBloc.recordPtpMomEntity.amount = amount;
    recordPtpMomBloc.recordPtpMomEntity.date = date;
    recordPtpMomBloc.recordPtpMomEntity.time = time;
    recordPtpMomBloc.recordPtpMomEntity.comments = comments;
    recordPtpMomBloc.recordPtpMomEntity.mentionText = mentionText;
  }

  void prepareRequestModel() {
    var recordPtpMomEntity = recordPtpMomBloc.recordPtpMomEntity;
    recordPtpMomRequestModel = RecordPtpMomRequestModel(
        contactMode: recordPtpMomEntity.selectModeOfContact.toString(),
        disposition: recordPtpMomEntity.selectDispositionEntity?.name ?? "");
    PtpMomWhichForm? whichCase = recordPtpMomEntity.whichFormCase();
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
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        break;
      case PtpMomWhichForm.willNotPayVisit:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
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
        break;
      case PtpMomWhichForm.canNotPayCall:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        break;
      case PtpMomWhichForm.customerNonContactableCall:
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.contactNo =
            recordPtpMomEntity.selectContactEntity?.phoneNumber;
        recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
        break;
      case PtpMomWhichForm.customerNonContactableVisit:
        recordPtpMomRequestModel.personContacted =
            recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.subDisposition =
            recordPtpMomEntity.selectDispositionEntity?.name ?? "";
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
        break;
      default:
        break;
    }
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

  void setDialogdata({String? status = "", String? errorMessage = ""}) {
    switch (status) {
      case "success":
        Map<String, dynamic> map = _getDialogData(
            recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity?.name,
            recordPtpMomBloc.recordPtpMomEntity.date);
        successRecordPtpMomAlert =
            RecordPtpMomAlert(true, map[kTitle], map[kDesc]);
        break;
      case "failure":
        failureRecordPtpMomAlert =
            RecordPtpMomAlert(false, kPtpFailure, errorMessage ?? "");
    }
  }

  group("RecordPtpMomBloc", () {
    // test(
    //     "verify emit PtpMomFieldChangeState when PtpMomMasterDataEvent is added",
    //     () async {
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
    //       .thenAnswer((_) => Future.value(
    //             Success(PTPMOMMasterDataOfflineEntity(dispositionDataEntity)),
    //           ));
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData())
    //       .thenAnswer((_) => Future.value(
    //             Success(PTPMOMConfigCollectionsDataEntity(
    //                 personContactedDataEntity: personContactedDataEntity,
    //                 proofOfVisitDataEntity: proofOfVisitDataEntity,
    //                 vehicleWithDataEntity: vehicleWithDataEntity)),
    //           ));
    //   recordPtpMomBloc.add(PtpMomMasterDataEvent());
    //   await untilCalled(
    //       () => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    //   await untilCalled(
    //       () => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData());
    //
    //   verify(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    //   verify(
    //       () => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData());
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomMasterDataEvent is added "
    //     "with success result", () async {
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
    //       .thenAnswer((_) => Future.value(
    //             Success(PTPMOMMasterDataOfflineEntity(
    //               dispositionDataEntity,
    //             )),
    //           ));
    //
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData())
    //       .thenAnswer((_) => Future.value(
    //             Success(PTPMOMConfigCollectionsDataEntity(
    //                 personContactedDataEntity: personContactedDataEntity,
    //                 proofOfVisitDataEntity: proofOfVisitDataEntity,
    //                 vehicleWithDataEntity: vehicleWithDataEntity)),
    //           ));
    //   recordPtpMomBloc.add(PtpMomMasterDataEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(showLoader: true),
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomMasterDataEvent is added "
    //     "with fail result", () async {
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
    //       .thenAnswer((_) => Future.value(
    //             Fail(ErrorResponse("", [""])),
    //           ));
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData())
    //       .thenAnswer((_) => Future.value(
    //             Fail(ErrorResponse("", [""])),
    //           ));
    //   recordPtpMomBloc.add(PtpMomMasterDataEvent());
    //   final expectedStates = [];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "verify emit PtpMomFieldChangeState when OnSearchIconTapEvent is added "
    //     "with success result", () async {
    //   when(() => mockRecordPtpMomRepository
    //           .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber))
    //       .thenAnswer((_) => Future.value(
    //             Success(hpaNumberEntity),
    //           ));
    //   recordPtpMomBloc.add(OnSearchIconTapEvent(
    //       accountDetailsRequestModel: accountDetailsRequestModel));
    //
    //   await untilCalled(() => mockRecordPtpMomRepository
    //       .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber));
    //
    //   verify(() => mockRecordPtpMomRepository.searchAccountDetailsHpaNumber(
    //       hpaNumber: hpaNumber));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when OnSearchIconTapEvent is added "
    //     "with success result", () async {
    //   when(() => mockRecordPtpMomRepository
    //           .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber))
    //       .thenAnswer((_) => Future.value(
    //             Success(hpaNumberEntity),
    //           ));
    //   recordPtpMomBloc.add(OnSearchIconTapEvent(
    //       accountDetailsRequestModel: accountDetailsRequestModel));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         hpaNumberEntity: hpaNumberEntity,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit RecordPtpAccountDetailsFailedState when OnSearchIconTapEvent is added "
    //     "with fail result", () async {
    //   when(() => mockRecordPtpMomRepository
    //           .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber))
    //       .thenAnswer((_) => Future.value(
    //             Fail(ErrorResponse("", [""])),
    //           ));
    //   recordPtpMomBloc.add(OnSearchIconTapEvent(
    //       accountDetailsRequestModel: accountDetailsRequestModel));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(showMessageCounter: 1, showMessage: ""),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as modeOfContact", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.modeOfContact,
    //       selectModeOfContact: selectModeOfContact));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as personContacted", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.personContacted,
    //       selectPersonContactedEntity: personContactedEntity));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectPersonContactedEntity: personContactedEntity,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as disposition", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.disposition,
    //       selectDispositionEntity: dispositionEntity));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectDispositionEntity: dispositionEntity,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as subDisposition", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.subDisposition,
    //       selectSubDispositionEntity: subDispositionEntity));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as amount", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.amount, amount: amount));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         amount: amount,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as date", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.date, date: date));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         date: date,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as time", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.time, time: time));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         time: time,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as address", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.address,
    //       selectAddressEntity: contactAddressEntity));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectAddressEntity: contactAddressEntity,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as contact", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.contact,
    //       selectContactEntity: contactNumberEntity));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         selectContactEntity: contactNumberEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as haveYouSeen", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.haveYouSeen,
    //       selectHaveSeenOption: selectHaveSeen));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as vehicleWith", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.vehicleWith,
    //       selectVehicleEntity: personContactedEntity));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectVehicleWithEntity: personContactedEntity,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as vehicleImages", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //       selectField: PtpMomFieldSelect.vehicleImages,
    //       selectedVehicleImages: vehicleImages));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as comments", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.comments,
    //     comments: comments,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         comments: comments,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as haveSeenInsuranceClaimForm", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.haveSeenInsuranceClaimForm,
    //     selectHaveSeenInsuranceFormOption: selectHaveSeenInsuranceFormOption,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         selectedSeenInsuranceClaimOption: selectHaveSeenInsuranceFormOption,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as insuranceClaimFormImages", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.insuranceClaimFormImages,
    //     selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as haveYouSeenFIR", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.haveYouSeenFIR,
    //     selectHaveYouSeenFIROption: selectedHaveSeenFIROption,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         selectedSeenFIROption: selectedHaveSeenFIROption,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as firImages", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.firImages,
    //     selectedFIRImages: selectedFIRImages,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as proofOfVisit", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.proofOfVisit,
    //     selectProofOfVisitEntity: selectProofOfVisitEntity,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         selectProofOfVisitEntity: selectProofOfVisitEntity,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as mentionText", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.mentionText,
    //     mentionText: mentionText,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as proofIfImages", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.proofIfImages,
    //     selectedProofOfImages: selectedProofOfImages,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit", () async {
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: selectModeOfContact,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
        "with PtpMomWhichForm as promiseToPayCall and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      setformData();
      prepareRequestModel();
      setDialogdata(status: success);
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpMomRequestModel: recordPtpMomRequestModel))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpMomResponseModel(
                    status: "", recordPtpMomResponseData: any())),
              ));
      recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
      final expectedStates = [
        PtpMomFieldChangeState(
            amount: amount,
            date: date,
            time: time,
            comments: comments,
            mentionText: mentionText,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
            selectedVehicleSeenOption: selectedVehicleSeenOption,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: vehicleImages,
            proofOfVisitEntities: proofOfVisitDataEntity,
            showLoader: true,
            selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
            selectedProofOfImages: selectedProofOfImages,
            selectedFIRImages: selectedFIRImages),
        PtpMomFieldChangeState(
            amount: amount,
            date: date,
            time: time,
            comments: comments,
            mentionText: mentionText,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
            selectedVehicleSeenOption: selectedVehicleSeenOption,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: vehicleImages,
            proofOfVisitEntities: proofOfVisitDataEntity,
            showLoader: false,
            selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
            selectedProofOfImages: selectedProofOfImages,
            selectedFIRImages: selectedFIRImages,
            recordPtpMomAlert: successRecordPtpMomAlert)
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as promiseToPayWalkInBranchCall and success result",
    //     () async {
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPayBranch, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as followupCall and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kFollowUp, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as promiseToPayVisit and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as promiseToPayWalkInBranchVisit and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPayBranch, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as followupVisit and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kFollowUp, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as customerNonContactableCall and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as customerNonContactableVisit"
    //     "with SubDisposition is DoorLocked and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kDoorLocked, "", "");
    //   ConfigurationsDataCommonEntity personContactedEntity =
    //       ConfigurationsDataCommonEntity(kOther);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as customerNonContactableVisit and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as customerNonContactableVisit and fail result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: failure);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Fail(ErrorResponse("", [""])),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: failureRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as canNotPayCall and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as canNotPayVisit"
    //     "with SubDisposition is and InsuranceClaimPending success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kInsuranceClaimPending, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as canNotPayVisit and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as willNotPayCall and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
    //     "with PtpMomWhichForm as willNotPayVisit and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setformData();
    //   prepareRequestModel();
    //   setDialogdata(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpMomRequestModel: recordPtpMomRequestModel))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpMomResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //     PtpMomFieldChangeState(
    //         amount: amount,
    //         date: date,
    //         time: time,
    //         comments: comments,
    //         mentionText: mentionText,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kVisit,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         selectPersonContactedEntity: personContactedEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages,
    //         recordPtpMomAlert: successRecordPtpMomAlert)
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // //cases to cover field validations
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as promiseToPayCall", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as promiseToPayWalkInBranchCall", () async {
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPayBranch, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as followupCall", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kFollowUp, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as promiseToPayVisit", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as promiseToPayWalkInBranchVisit", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPayBranch, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as followupVisit", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kFollowUp, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as customerNonContactableCall", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as customerNonContactableVisit"
    //     "with SubDisposition is DoorLocked", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kDoorLocked, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as customerNonContactableVisit", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as canNotPayCall", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         isSubmitEnable: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as canNotPayVisit"
    //     "with SubDisposition is InsuranceClaimPending", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kInsuranceClaimPending, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as canNotPayVisit"
    //     "with SubDisposition is VehicleTheftStolen", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kVehicleTheftStolen, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as canNotPayVisit"
    //     "with SubDisposition is VehicleSeized", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kVehicleSeized, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       isSubmitEnable: true,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as willNotPayVisit"
    //     "with SubDisposition is InsuranceClaimPending", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kInsuranceClaimPending, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as willNotPayVisit"
    //     "with SubDisposition is VehicleTheftStolen", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kVehicleTheftStolen, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as willNotPayVisit"
    //     "with SubDisposition is VehicleSeized", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   SubDispositionDataOfflineModelEntity subDispositionEntity =
    //       SubDispositionDataOfflineModelEntity(kVehicleSeized, "", "");
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       isSubmitEnable: true,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as canNotPayVisit", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as canNotPayVisit", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as willNotPayCall", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //         isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //         fieldError: fieldError,
    //         modeOfContact: modeOfContact,
    //         selectModeOfContact: kCall,
    //         selectDispositionEntity: selectDispositionEntity,
    //         selectSubDispositionEntity: subDispositionEntity,
    //         haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //         selectedVehicleSeenOption: selectedVehicleSeenOption,
    //         addressEntities: addressEntities,
    //         personContactedEntities: personContactedDataEntity,
    //         dispositionEntities: dispositionDataEntity,
    //         subDispositionEntities: subDispositionDataEntity,
    //         contactEntities: contactEntities,
    //         vehicleWithEntities: vehicleWithDataEntity,
    //         selectedVehicleImages: vehicleImages,
    //         proofOfVisitEntities: proofOfVisitDataEntity,
    //         showLoader: false,
    //         isSubmitEnable: true,
    //         selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //         selectedProofOfImages: selectedProofOfImages,
    //         selectedFIRImages: selectedFIRImages),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
    //
    // test(
    //     "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
    //     "with selectField as supervisorVisit "
    //     "with PtpMomWhichForm as willNotPayVisit", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   recordPtpMomBloc.add(PtpMomFieldChangeEvent(
    //     selectField: PtpMomFieldSelect.supervisorVisit,
    //     isSupervisorVisit: isRequestForSupervisorVisit,
    //   ));
    //   final expectedStates = [
    //     PtpMomFieldChangeState(
    //       isRequestForSupervisorVisit: isRequestForSupervisorVisit,
    //       fieldError: fieldError,
    //       modeOfContact: modeOfContact,
    //       selectModeOfContact: kVisit,
    //       selectDispositionEntity: selectDispositionEntity,
    //       selectSubDispositionEntity: subDispositionEntity,
    //       haveYouSeenVehicleOptions: haveYouSeenVehicleOptions,
    //       selectedVehicleSeenOption: selectedVehicleSeenOption,
    //       addressEntities: addressEntities,
    //       personContactedEntities: personContactedDataEntity,
    //       dispositionEntities: dispositionDataEntity,
    //       subDispositionEntities: subDispositionDataEntity,
    //       contactEntities: contactEntities,
    //       vehicleWithEntities: vehicleWithDataEntity,
    //       selectedVehicleImages: vehicleImages,
    //       proofOfVisitEntities: proofOfVisitDataEntity,
    //       showLoader: false,
    //       selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
    //       selectedProofOfImages: selectedProofOfImages,
    //       selectedFIRImages: selectedFIRImages,
    //       selectPersonContactedEntity: personContactedEntity,
    //     ),
    //   ];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });
  });
}
