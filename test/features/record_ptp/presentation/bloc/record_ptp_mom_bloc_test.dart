import "package:dls/assets/app_asset.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import 'package:fos_collection/core/entity/contact_number_entity.dart';
import "package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/ptp_disposition_constants.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import 'package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart';
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_req_model.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/record_ptp_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRecordPtpMomRepository extends Mock implements RecordPtpRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockPTPMOMMasterDataRepository extends Mock
    implements PTPMOMMasterDataRepository {}

class MockAllocatedAccountsRepository extends Mock implements AllocatedAccountsRepository{}

class MockAccountDetailsRepository extends Mock implements AccountDetailsRepository{}

void main() {
  late MockRecordPtpMomRepository mockRecordPtpMomRepository;
  late RecordPtpBloc recordPtpMomBloc;
  late MockPTPMOMMasterDataRepository mockPTPMOMMasterDataRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockAccountDetailsRepository mockAccountDetailsRepository;

  List<DispositionDataOfflineModelEntity> dispositionDataEntity = [];
  List<ConfigurationsDataCommonEntity> personContactedDataEntity = [];
  List<ConfigurationsDataCommonEntity> vehicleWithDataEntity = [];
  List<ConfigurationsDataCommonEntity> proofOfVisitDataEntity = [];
  List<AddressEntity> addressEntities = [];
  List<ContactNumberEntity> contactEntities = [];

  AddressEntity contactAddressEntity = AddressEntity();
  addressEntities.add(contactAddressEntity);
  ContactNumberEntity contactNumberEntity = ContactNumberEntity();
  contactEntities.add(contactNumberEntity);

  List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [];
  SubDispositionDataOfflineModelEntity subDispositionEntity =
      SubDispositionDataOfflineModelEntity("", "", "", 0, false, false);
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
  late RecordPtpRequestModel recordPtpMomRequestModel;
  final String success = "success";
  final String failure = "failure";
  final String hpaNumber = "123";
  final String mentionText = "";
  final String selectHaveSeenInsuranceFormOption = "";
  final String selectedHaveSeenFIROption = "";
  final bool isRequestForSupervisorVisit = false;
  RecordPtpHpaSearchEntity hpaNumberEntity =
      RecordPtpHpaSearchEntity(contactNumberEntity: contactEntities);
  AccountDetailsRequestModel accountDetailsRequestModel =
      AccountDetailsRequestModel(hpaNumber: hpaNumber);
  RecordPtpAlert successRecordPtpMomAlert = RecordPtpAlert(
      image: AppAsset.document_success,
      title: "PTP recorded successfully.",
      description: "PTP scheduled for SEP 24 Jun 2023, Wednesday");

  RecordPtpAlert failureRecordPtpMomAlert = RecordPtpAlert(
      image: AppAsset.document_failed,
      title: "PTP Failure.",
      description: "PTP scheduled for SEP 24 Jun 2023, Wednesday is Failure");

  Key stateKey = UniqueKey();
  List<ConfigurationsDataEntity>? configDataEntity = [];
  List<DateTime> ptpDateList = [];
//TODO: We need to fix

  setUp(() {
    mockRecordPtpMomRepository = MockRecordPtpMomRepository();
    mockPTPMOMMasterDataRepository = MockPTPMOMMasterDataRepository();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockAccountDetailsRepository = MockAccountDetailsRepository();
    recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: mockRecordPtpMomRepository,
        masterDataRepositoryObj: mockPTPMOMMasterDataRepository,
        accountDetailsRepository: mockAccountDetailsRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);
    recordPtpMomBloc.recordPtpMomEntity = RecordPtpEntity();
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
    recordPtpMomBloc.ptpDateList = ptpDateList;
  });

  tearDown(() {
    recordPtpMomBloc.close();
  });

  void setFormData() {
    recordPtpMomBloc.recordPtpMomEntity.amount = amount;
    recordPtpMomBloc.recordPtpMomEntity.date = date;
    recordPtpMomBloc.recordPtpMomEntity.time = time;
    recordPtpMomBloc.recordPtpMomEntity.comments = comments;
    recordPtpMomBloc.recordPtpMomEntity.mentionText = mentionText;
  }

  // void prepareRequestModel() {
  //   var recordPtpMomEntity = recordPtpMomBloc.recordPtpMomEntity;
  //   recordPtpMomRequestModel = RecordPtpRequestModel(
  //     hpaNo: recordPtpMomEntity.hpaNumberEntity?.hpaNumber ?? "",
  //     contactMode: recordPtpMomEntity.selectModeOfContact.toString(),
  //     disposition: recordPtpMomEntity.selectDispositionEntity?.name ?? "",
  //     actionCode: recordPtpMomEntity.selectDispositionEntity?.actionCode ?? "",
  //   );
  //   RecordPtpWhichForm? whichCase = recordPtpMomEntity.whichFormCase();
  //   switch (whichCase) {
  //     case RecordPtpWhichForm.promiseToPayCall:
  //       recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
  //       recordPtpMomRequestModel.ptpDate =
  //           DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
  //       recordPtpMomRequestModel.time = recordPtpMomEntity.time;
  //       recordPtpMomRequestModel.address =
  //           recordPtpMomEntity.selectAddressEntity?.address().toString();
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       break;
  //     case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
  //       recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
  //       recordPtpMomRequestModel.ptpDate =
  //           DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       break;
  //     case RecordPtpWhichForm.followupCall:
  //       recordPtpMomRequestModel.ptpDate =
  //           DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       recordPtpMomRequestModel.contactNo =
  //           recordPtpMomEntity.selectContactEntity?.phoneNumber;
  //       break;
  //     case RecordPtpWhichForm.promiseToPayVisit:
  //       recordPtpMomRequestModel.personContacted =
  //           recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
  //       recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
  //       recordPtpMomRequestModel.ptpDate =
  //           DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
  //       recordPtpMomRequestModel.time = recordPtpMomEntity.time;
  //       recordPtpMomRequestModel.address =
  //           recordPtpMomEntity.selectAddressEntity?.address().toString();
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       recordPtpMomRequestModel.isVehicleSeen =
  //           recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
  //       recordPtpMomRequestModel.vehicleIsWith =
  //           recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
  //       recordPtpMomRequestModel.vehicleImage =
  //           CommonUtils.convertImagesToBase64(
  //               recordPtpMomEntity.selectedVehicleImages);
  //       break;
  //     case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
  //       recordPtpMomRequestModel.personContacted =
  //           recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
  //       recordPtpMomRequestModel.ptpAmount = recordPtpMomEntity.amount?.toInt();
  //       recordPtpMomRequestModel.ptpDate =
  //           DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       recordPtpMomRequestModel.isVehicleSeen =
  //           recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
  //       recordPtpMomRequestModel.vehicleIsWith =
  //           recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
  //       recordPtpMomRequestModel.vehicleImage =
  //           CommonUtils.convertImagesToBase64(
  //               recordPtpMomEntity.selectedVehicleImages);
  //       break;
  //     case RecordPtpWhichForm.followupVisit:
  //       recordPtpMomRequestModel.personContacted =
  //           recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
  //       recordPtpMomRequestModel.address =
  //           recordPtpMomEntity.selectAddressEntity?.address().toString();
  //       recordPtpMomRequestModel.ptpDate =
  //           DateTimeHelper.changeDateFormatRecordPtp(recordPtpMomEntity.date);
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       recordPtpMomRequestModel.isVehicleSeen =
  //           recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
  //       recordPtpMomRequestModel.vehicleIsWith =
  //           recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
  //       recordPtpMomRequestModel.vehicleImage =
  //           CommonUtils.convertImagesToBase64(
  //               recordPtpMomEntity.selectedVehicleImages);
  //       break;
  //     case RecordPtpWhichForm.willNotPayCall:
  //       recordPtpMomRequestModel.subDisposition =
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
  //       recordPtpMomRequestModel.actionCode =
  //           recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       break;
  //     case RecordPtpWhichForm.willNotPayVisit:
  //       recordPtpMomRequestModel.subDisposition =
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
  //       recordPtpMomRequestModel.actionCode =
  //           recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
  //       recordPtpMomRequestModel.personContacted =
  //           recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       recordPtpMomRequestModel.isVehicleSeen =
  //           recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //           kInsuranceClaimPending) {
  //         recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes
  //             ? true
  //             : false;
  //         if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
  //             recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
  //           recordPtpMomRequestModel.insuranceClaimFormImage =
  //               CommonUtils.convertImagesToBase64(
  //                   recordPtpMomEntity.selectedInsuranceClaimFormImages);
  //         }
  //       }
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //           kVehicleTheftStolen) {
  //         recordPtpMomEntity.selectedHaveSeenFIROption == kYes ? true : false;
  //         if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
  //             recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
  //           recordPtpMomRequestModel.fir = CommonUtils.convertImagesToBase64(
  //               recordPtpMomEntity.selectedFIRImages);
  //         }
  //       }
  //       if (recordPtpMomEntity.selectedVehicleSeenOption == kYes &&
  //           recordPtpMomEntity.selectedVehicleImages.isNotEmpty) {
  //         recordPtpMomRequestModel.vehicleImage =
  //             CommonUtils.convertImagesToBase64(
  //                 recordPtpMomEntity.selectedVehicleImages);
  //       }
  //       recordPtpMomRequestModel.vehicleIsWith =
  //           recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
  //
  //       break;
  //     case RecordPtpWhichForm.canNotPayVisit:
  //       recordPtpMomRequestModel.subDisposition =
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
  //       recordPtpMomRequestModel.actionCode =
  //           recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
  //       recordPtpMomRequestModel.personContacted =
  //           recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       recordPtpMomRequestModel.isVehicleSeen =
  //           recordPtpMomEntity.selectedVehicleSeenOption == kYes ? true : false;
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //           kInsuranceClaimPending) {
  //         recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes
  //             ? true
  //             : false;
  //         if (recordPtpMomEntity.selectedInsuranceClaimFormOption == kYes &&
  //             recordPtpMomEntity.selectedInsuranceClaimFormImages.isNotEmpty) {
  //           recordPtpMomRequestModel.insuranceClaimFormImage =
  //               CommonUtils.convertImagesToBase64(
  //                   recordPtpMomEntity.selectedInsuranceClaimFormImages);
  //         }
  //       }
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //           kVehicleTheftStolen) {
  //         recordPtpMomEntity.selectedHaveSeenFIROption == kYes ? true : false;
  //         if (recordPtpMomEntity.selectedHaveSeenFIROption == kYes &&
  //             recordPtpMomEntity.selectedFIRImages.isNotEmpty) {
  //           recordPtpMomRequestModel.fir = CommonUtils.convertImagesToBase64(
  //               recordPtpMomEntity.selectedFIRImages);
  //         }
  //       }
  //       if (recordPtpMomEntity.selectedVehicleSeenOption == kYes) {
  //         recordPtpMomRequestModel.vehicleImage =
  //             CommonUtils.convertImagesToBase64(
  //                 recordPtpMomEntity.selectedVehicleImages);
  //         recordPtpMomRequestModel.vehicleIsWith =
  //             recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
  //       }
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //           kCustomerExpired) {
  //         if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
  //           recordPtpMomRequestModel.deathCertificateImage =
  //               CommonUtils.convertImagesToBase64(
  //                   recordPtpMomEntity.selectedDeathCertificateImages);
  //         }
  //       }
  //       break;
  //     case RecordPtpWhichForm.canNotPayCall:
  //       recordPtpMomRequestModel.subDisposition =
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
  //       recordPtpMomRequestModel.actionCode =
  //           recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //           kCustomerExpired) {
  //         if (recordPtpMomEntity.selectedDeathCertificateImages.isNotEmpty) {
  //           recordPtpMomRequestModel.deathCertificateImage =
  //               CommonUtils.convertImagesToBase64(
  //                   recordPtpMomEntity.selectedDeathCertificateImages);
  //         }
  //       }
  //       break;
  //     case RecordPtpWhichForm.customerNonContactableCall:
  //       recordPtpMomRequestModel.subDisposition =
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
  //       recordPtpMomRequestModel.actionCode =
  //           recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
  //       recordPtpMomRequestModel.contactNo =
  //           recordPtpMomEntity.selectContactEntity?.phoneNumber;
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       break;
  //     case RecordPtpWhichForm.customerNonContactableVisit:
  //       recordPtpMomRequestModel.personContacted =
  //           recordPtpMomEntity.selectPersonContactedEntity?.name ?? "";
  //       recordPtpMomRequestModel.subDisposition =
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ?? "";
  //       recordPtpMomRequestModel.actionCode =
  //           recordPtpMomEntity.selectSubDispositionEntity?.actionCode ?? "";
  //       recordPtpMomRequestModel.address =
  //           recordPtpMomEntity.selectAddressEntity?.address().toString();
  //       recordPtpMomRequestModel.comments = recordPtpMomEntity.comments ?? "";
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //           kDoorLocked) {
  //         recordPtpMomRequestModel.visitTypeProof =
  //             recordPtpMomEntity.selectProofOfVisitEntity?.name ?? "";
  //         if (recordPtpMomEntity.selectProofOfVisitEntity?.name == kOther) {
  //           recordPtpMomRequestModel.mentionText =
  //               recordPtpMomEntity.mentionText ?? "";
  //         }
  //         recordPtpMomRequestModel.imageProof =
  //             CommonUtils.convertImagesToBase64(
  //                 recordPtpMomEntity.selectedProofOfImages);
  //         recordPtpMomRequestModel.isVehicleSeen =
  //             recordPtpMomEntity.selectedVehicleSeenOption == kYes
  //                 ? true
  //                 : false;
  //         if (recordPtpMomEntity.selectedVehicleSeenOption == kYes) {
  //           recordPtpMomRequestModel.vehicleIsWith =
  //               recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
  //           recordPtpMomRequestModel.vehicleImage =
  //               CommonUtils.convertImagesToBase64(
  //                   recordPtpMomEntity.selectedVehicleImages);
  //         }
  //       }
  //       if (recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //               kCustomerNotAvailableAddress ||
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //               kCustomerOutOFStation ||
  //           recordPtpMomEntity.selectSubDispositionEntity?.name ==
  //               kCustomerNotTrackableAndVehicleTraceable) {
  //         recordPtpMomRequestModel.isVehicleSeen =
  //             recordPtpMomEntity.selectedVehicleSeenOption == kYes
  //                 ? true
  //                 : false;
  //         if (recordPtpMomEntity.selectedVehicleSeenOption == kYes) {
  //           recordPtpMomRequestModel.vehicleIsWith =
  //               recordPtpMomEntity.selectVehicleWithEntity?.name ?? "";
  //           recordPtpMomRequestModel.vehicleImage =
  //               CommonUtils.convertImagesToBase64(
  //                   recordPtpMomEntity.selectedVehicleImages);
  //         }
  //       }
  //       break;
  //     default:
  //       break;
  //   }
  // }
  //
  // Map<String, dynamic> getDialogData(
  //     String? dispositionName, DateTime? selectedDate) {
  //   String? selectedDateString =
  //       DateTimeHelper.changeDateFormatRecordPtpPopup(selectedDate);
  //   Map<String, dynamic> dialogDetailsMap = {};
  //   switch (dispositionName) {
  //     case kPromiseToPay:
  //       dialogDetailsMap = {
  //         kTitle: kPtpSuccessMsgTitle,
  //         kDesc: "PTP scheduled for\n$selectedDateString"
  //       };
  //       return dialogDetailsMap;
  //     case kPromiseToPayBranch:
  //       dialogDetailsMap = {
  //         kTitle: kPtpBranchSuccessMsgTitle,
  //         kDesc: "PTP scheduled for\n$selectedDateString"
  //       };
  //       return dialogDetailsMap;
  //     case kFollowUp:
  //       dialogDetailsMap = {
  //         kTitle: kFollowUpSuccessMsgTitle,
  //         kDesc: "Follow up scheduled for\n$selectedDateString"
  //       };
  //       return dialogDetailsMap;
  //     case kCanNotPay:
  //       dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
  //       return dialogDetailsMap;
  //     case kWillNotPay:
  //       dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
  //       return dialogDetailsMap;
  //     case kCustomerNonContactble:
  //       dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
  //       return dialogDetailsMap;
  //     default:
  //       dialogDetailsMap = {kTitle: kMomSuccessMsgTitle, kDesc: ""};
  //       return dialogDetailsMap;
  //   }
  // }
  //
  // void setDialogData({String? status = "", String? errorMessage = ""}) {
  //   switch (status) {
  //     case "success":
  //       Map<String, dynamic> map = getDialogData(
  //           recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity?.name,
  //           recordPtpMomBloc.recordPtpMomEntity.date);
  //       successRecordPtpMomAlert = RecordPtpAlert(
  //           isSuccess: true, title: map[kTitle], description: map[kDesc]);
  //       break;
  //     case "failure":
  //       failureRecordPtpMomAlert = RecordPtpAlert(
  //           isSuccess: false,
  //           title: kPtpFailure,
  //           description: errorMessage ?? "");
  //   }
  // }
  //
  // List<DateTime> getPTPDateList() {
  //   List<DateTime> datetimeValuesList = DateTimeHelper.getNextCalenderDays(
  //       recordPtpMomBloc.recordPtpMomEntity.hpaNumberEntity?.lineOfBusiness ==
  //               kBFE
  //           ? kNextOneMonth
  //           : kNextEightDays,
  //       DateTime.now(),
  //       recordPtpMomBloc.recordPtpMomEntity.hpaNumberEntity?.lineOfBusiness ==
  //               kBFE
  //           ? false
  //           : true);
  //   return datetimeValuesList;
  // }

  group("RecordPtpMomBloc", () {
    /*
    // test(
    //     "verify emit RecordPtpDataState when RecordPtpMasterDataEvent is added",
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
    //   recordPtpMomBloc.add(RecordPtpMasterDataEvent());
    //   await untilCalled(
    //       () => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    //   await untilCalled(
    //       () => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData());
    //
    //   verify(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    //   verify(
    //       () => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData());
    // });

    // test(
    //     "emit RecordPtpDataState when RecordPtpMasterDataEvent is added "
    //     "with success result", () async {
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
    //       .thenAnswer((_) => Future.value(
    //             Success(PTPMOMMasterDataOfflineEntity(
    //               dispositionDataEntity,
    //             )),
    //           ));
    //
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData())
    //       .thenAnswer((_) => Future.value(Success(
    //           PTPMOMConfigCollectionsDataEntity(
    //               configDataEntity: configDataEntity,
    //               personContactedDataEntity: personContactedDataEntity,
    //               proofOfVisitDataEntity: proofOfVisitDataEntity,
    //               vehicleWithDataEntity: vehicleWithDataEntity))));
    //
    //   recordPtpMomBloc.add(RecordPtpMasterDataEvent());
    //
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey, ptpDateList: ptpDateList, showLoader: true),
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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

    // test(
    //     "emit RecordPtpDataState when RecordPtpMasterDataEvent is added "
    //     "with fail result", () async {
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
    //       .thenAnswer((_) => Future.value(
    //             Fail(ErrorResponse("", [""])),
    //           ));
    //   when(() => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData())
    //       .thenAnswer((_) => Future.value(
    //             Fail(ErrorResponse("", [""])),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpMasterDataEvent());
    //   final expectedStates = [];
    //   expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    // });

    test(
        "verify emit RecordPtpDataState when RecordPtpHpaSearchEvent is added "
        "with success result", () async {
      when(() => mockRecordPtpMomRepository
              .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber))
          .thenAnswer((_) => Future.value(
                Success(hpaNumberEntity),
              ));
      recordPtpMomBloc.add(RecordPtpHpaSearchEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));

      await untilCalled(() => mockRecordPtpMomRepository
          .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber));

      verify(() => mockRecordPtpMomRepository.searchAccountDetailsHpaNumber(
          hpaNumber: hpaNumber));
    });

    test(
        "emit RecordPtpDataState when RecordPtpHpaSearchEvent is added "
        "with success result", () async {
      when(() => mockRecordPtpMomRepository
              .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber))
          .thenAnswer((_) => Future.value(
                Success(hpaNumberEntity),
              ));
      recordPtpMomBloc.add(RecordPtpHpaSearchEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            hpaNumberEntity: hpaNumberEntity,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpAccountDetailsFailedState when RecordPtpHpaSearchEvent is added "
        "with fail result", () async {
      when(() => mockRecordPtpMomRepository
              .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      recordPtpMomBloc.add(RecordPtpHpaSearchEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      final expectedStates = [
        RecordPtpDataState(key: stateKey, showMessage: ""),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as modeOfContact", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.modeOfContact,
          selectModeOfContact: selectModeOfContact));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as personContacted", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.personContacted,
          selectPersonContactedEntity: personContactedEntity));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectPersonContactedEntity: personContactedEntity,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as disposition", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.disposition,
          selectDispositionEntity: dispositionEntity));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectDispositionEntity: dispositionEntity,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as subDisposition", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.subDisposition,
          selectSubDispositionEntity: subDispositionEntity));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
            selectSubDispositionEntity: subDispositionEntity,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as amount", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.amount, amount: amount));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            amount: amount,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as date", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.date, date: date));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            date: date,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as calender date", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.calenderDate, calenderDate: ""));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            calenderDate: "",
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as time", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.time, time: time));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            time: time,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    //TODO: We need to fix
    *//*
    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as address", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.address,
          selectAddressEntity: contactAddressEntity));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectAddressEntity: contactAddressEntity,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    //TODO: We need to fix

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as contact", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.contact,
          selectContactEntity: contactNumberEntity));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
            selectContactEntity: contactNumberEntity,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as haveYouSeen", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.haveYouSeen,
          selectHaveSeenOption: selectHaveSeen));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as vehicleWith", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.vehicleWith,
          selectVehicleEntity: personContactedEntity));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectVehicleWithEntity: personContactedEntity,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as vehicleImages", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.vehicleImages,
          selectedVehicleImages: vehicleImages));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as comments", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.comments,
        comments: comments,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            comments: comments,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as haveSeenInsuranceClaimForm", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.haveSeenInsuranceClaimForm,
        selectHaveSeenInsuranceFormOption: selectHaveSeenInsuranceFormOption,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            selectedSeenInsuranceClaimOption: selectHaveSeenInsuranceFormOption,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as insuranceClaimFormImages", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.insuranceClaimFormImages,
        selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as haveYouSeenFIR", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.haveYouSeenFIR,
        selectHaveYouSeenFIROption: selectedHaveSeenFIROption,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            selectedSeenFIROption: selectedHaveSeenFIROption,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as firImages", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.firImages,
        selectedFIRImages: selectedFIRImages,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as proofOfVisit", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.proofOfVisit,
        selectProofOfVisitEntity: selectProofOfVisitEntity,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            selectProofOfVisitEntity: selectProofOfVisitEntity,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as mentionText", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.mentionText,
        mentionText: mentionText,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            mentionText: mentionText,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as proofIfImages", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.proofIfImages,
        selectedProofOfImages: selectedProofOfImages,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: selectModeOfContact,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    //Note: need to fix these PTP MOM submission related cases after ptp_mom submit api integration.
    // test(
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as promiseToPayCall and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.initial,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as promiseToPayWalkInBranchCall and success result",
    //     () async {
    //
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kPromiseToPayBranch, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as followupCall and success result", () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kFollowUp, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as promiseToPayVisit and success result",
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
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as promiseToPayWalkInBranchVisit and success result",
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
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as followupVisit and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kFollowUp, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as customerNonContactableCall and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCustomerNonContactble, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as customerNonContactableVisit"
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
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as customerNonContactableVisit and success result",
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
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as customerNonContactableVisit and fail result",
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
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: failure);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Fail(ErrorResponse("", [""])),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as canNotPayCall and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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

    // test(
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as canNotPayVisit"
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
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as canNotPayVisit and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kCanNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as willNotPayCall and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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

    // test(
    //     "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
    //     "with RecordPtpWhichForm as willNotPayVisit and success result",
    //     () async {
    //   recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
    //   var selectDispositionEntity = DispositionDataOfflineModelEntity(
    //       kWillNotPay, "", subDispositionDataEntity);
    //   recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
    //       selectDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
    //       subDispositionEntity;
    //   recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
    //       personContactedEntity;
    //   setFormData();
    //   prepareRequestModel();
    //   setDialogData(status: success);
    //   when(() => mockRecordPtpMomRepository.recordPtpMom(
    //           recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
    //       .thenAnswer((_) => Future.value(
    //             Success(RecordPtpResponseModel(
    //                 status: "",
    //                 recordPtpMomResponseData: RecordPtpMomResponseData())),
    //           ));
    //   recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
    //   final expectedStates = [
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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
    //     RecordPtpDataState(
    //         key: stateKey,
    //         ptpDateList: ptpDateList,
    //         ptpMomState: RecordPtpStateStatus.updateField,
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

    //cases to cover field validations
    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as promiseToPayCall", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as promiseToPayWalkInBranchCall", () async {
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPayBranch, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as followupCall", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kFollowUp, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as followupCall and LineofBusiness is BFE",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kFollowUp, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.hpaNumberEntity =
          RecordPtpHpaSearchEntity(lineOfBusiness: "BFE");
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kCall,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          hpaNumberEntity: RecordPtpHpaSearchEntity(lineOfBusiness: "BFE"),
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as promiseToPayVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as promiseToPayWalkInBranchVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPayBranch, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as followupVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kFollowUp, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as followupVisit with LineOfBusiness is BFE",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kFollowUp, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.hpaNumberEntity =
          RecordPtpHpaSearchEntity(lineOfBusiness: "BFE");
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
          hpaNumberEntity: RecordPtpHpaSearchEntity(lineOfBusiness: "BFE"),
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as customerNonContactableCall", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerNonContactble, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as customerNonContactableVisit"
        "with SubDisposition is DoorLocked", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerNonContactble, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(kDoorLocked, "", "");
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as customerNonContactableVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerNonContactble, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayCall", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            isSubmitEnable: true,
            selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
            selectedProofOfImages: selectedProofOfImages,
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayVisit"
        "with SubDisposition is InsuranceClaimPending", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(kInsuranceClaimPending, "", "");
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayVisit"
        "with SubDisposition is VehicleTheftStolen", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(kVehicleTheftStolen, "", "");
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayVisit"
        "with SubDisposition is VehicleSeized", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(kVehicleSeized, "", "");
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          isSubmitEnable: true,
          selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
          selectedProofOfImages: selectedProofOfImages,
          selectedFIRImages: selectedFIRImages,
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as willNotPayVisit"
        "with SubDisposition is InsuranceClaimPending", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(kInsuranceClaimPending, "", "");
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as willNotPayVisit"
        "with SubDisposition is VehicleTheftStolen", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(kVehicleTheftStolen, "", "");
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as willNotPayVisit"
        "with SubDisposition is VehicleSeized", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(kVehicleSeized, "", "");
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          isSubmitEnable: true,
          selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
          selectedProofOfImages: selectedProofOfImages,
          selectedFIRImages: selectedFIRImages,
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as willNotPayCall", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            isSubmitEnable: true,
            selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
            selectedProofOfImages: selectedProofOfImages,
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as willNotPayVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with RecordPtpWhichForm as PaymentDoneByCustomerCall", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPaymentDoneByCustomer, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            isSubmitEnable: true,
            selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
            selectedProofOfImages: selectedProofOfImages,
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with RecordPtpWhichForm as PaymentDoneByCustomerVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPaymentDoneByCustomer, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with RecordPtpWhichForm as SendPaymentLinkCall", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kSendPaymentLink, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            key: stateKey,
            ptpDateList: ptpDateList,
            ptpMomState: RecordPtpStateStatus.updateField,
            isRequestForSupervisorVisit: isRequestForSupervisorVisit,
            fieldError: fieldError,
            modeOfContact: modeOfContact,
            selectModeOfContact: kCall,
            selectDispositionEntity: selectDispositionEntity,
            selectSubDispositionEntity: subDispositionEntity,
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
            isSubmitEnable: true,
            selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
            selectedProofOfImages: selectedProofOfImages,
            selectedFIRImages: selectedFIRImages),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with RecordPtpWhichForm as SendPaymentLinkVisit", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kSendPaymentLink, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
          key: stateKey,
          ptpDateList: ptpDateList,
          ptpMomState: RecordPtpStateStatus.updateField,
          isRequestForSupervisorVisit: isRequestForSupervisorVisit,
          fieldError: fieldError,
          modeOfContact: modeOfContact,
          selectModeOfContact: kVisit,
          selectDispositionEntity: selectDispositionEntity,
          selectSubDispositionEntity: subDispositionEntity,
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
          selectPersonContactedEntity: personContactedEntity,
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });*/

    test(
        "emit RecordPtpDataState when RecordPtpCollectPaymentProceedEvent is added "
            "offlineRestriction with success", () async {

      when(()=>mockRecordPtpMomRepository.offlineRestriction())
          .thenAnswer((_) => Future.value(Success(null)));
      recordPtpMomBloc.add(RecordPtpCollectPaymentProceedEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
        showLoader: true
      );

      var successState = recordPtpMomBloc.state.copyWith(
        key: ValueKey(0),
        showLoader: false,
        collectPaymentScreenNavigation: true,
      );
      final expectedStates = [
        loadingState,
        successState
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpCollectPaymentProceedEvent is added "
            "offlineRestriction with failure"
            "exceeds OfflineNoOfRecipeCollectionLimit", () async {

      when(()=>mockRecordPtpMomRepository.offlineRestriction())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("ER001", []))));
      recordPtpMomBloc.add(RecordPtpCollectPaymentProceedEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          showLoader: true
      );
      var description= kReceiptLimitExceededMsg.replaceAll(
          "{1}", "${DispositionConfig.kFEsOfflineNoOfRecipeCollectionLimit}");

      var failureState = recordPtpMomBloc.state.copyWith(
          showLoader: false,
          recordPtpMomAlert: RecordPtpAlert(
            image: AppAsset.withdraw_prompt,
            title: kLimitExceeded,
            description: description,
            isPopToPrevious: false,
          ));
      final expectedStates = [
        loadingState,
        failureState
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpCollectPaymentProceedEvent is added "
            "offlineRestriction with failure"
            "exceeds OfflineAmountCollectionLimit", () async {

      when(()=>mockRecordPtpMomRepository.offlineRestriction())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("ER002", []))));
      recordPtpMomBloc.add(RecordPtpCollectPaymentProceedEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          showLoader: true
      );
      var description = kCashLimitExceededMsg.replaceAll("{1}",
          "${DispositionConfig.kFEsOfflineAmountCollectionLimitInChar}");

      var failureState = recordPtpMomBloc.state.copyWith(
          showLoader: false,
          recordPtpMomAlert: RecordPtpAlert(
            image: AppAsset.withdraw_prompt,
            title: kLimitExceeded,
            description: description,
            isPopToPrevious: false,
          ));
      final expectedStates = [
        loadingState,
        failureState
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

  });

}
