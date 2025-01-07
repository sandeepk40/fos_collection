import "package:database/master/master_database_connector.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/extensions/number_extensions.dart";
import "package:fos_collection/core/utils/date_time_helper.dart"
    as date_time_helper;
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/record_ptp_repository_manager.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/undeposited_payments_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../collection_dashboard/presentation/bloc/collection_home_bloc_test.dart";

class MockRecordPtpMomRepository extends Mock
    implements RecordPtpRepositoryManager {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockPTPMOMMasterDataRepository extends Mock
    implements PTPMOMMasterDataRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

class MockUnDepositedPaymentsRepository extends Mock
    implements UnDepositedPaymentsRepository {}

class MockSystemStatusManager extends Mock implements SystemStatusManagerImpl {}

class MockStorage extends Mock implements Storage {
  @override
  Future getItem({required String key}) {
    return Future.value("");
  }
}

class MockConfigMasterDataRepository extends Mock
    implements ConfigMasterDataRepositoryImpl {
  @override
  Future<bool> fetchMasterConfigData() {
    // TODO: implement fetchMasterConfigData
    return Future.value(true);
  }
}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {
  @override
  Future<bool> storeUserLocationData(
      {required double latitude,
      required double longitude,
      required DateTime currentDate}) {
    return Future.value(true);
  }
}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {}

void main() {
  late MockRecordPtpMomRepository mockRecordPtpMomRepository;
  late RecordPtpBloc recordPtpMomBloc;
  late MockPTPMOMMasterDataRepository mockPTPMOMMasterDataRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late MockUnDepositedPaymentsRepository mockUnDepositedPaymentsRepository;
  late MockSystemStatusManager mockSystemStatusManager;
  late MockStorage mockStorage;
  late MockConfigMasterDataRepository mockConfigMasterDataRepository;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockUserInfoRepository mockUserInfoRepository;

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
      SubDispositionDataOfflineModelEntity("", "", "", 0, false, false, false);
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
  List<XFile> selectedConsentLetterImages = [];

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
  final String success = "success";
  final String failure = "failure";
  final String mentionText = "";
  final String selectHaveSeenInsuranceFormOption = "";
  final String selectedHaveSeenFIROption = "";
  final bool isRequestForSupervisorVisit = false;
  RecordPtpAlert successRecordPtpMomAlert = RecordPtpAlert(
      image: AppAsset.document_success,
      title: "PTP recorded successfully.",
      description: "PTP scheduled for SEP 24 Jun 2023, Wednesday");

  RecordPtpAlert failureRecordPtpMomAlert = RecordPtpAlert(
      image: AppAsset.document_failed,
      title:
          "Disposition could not be registered successfully. Please retry after some time or contact helpdesk.",
      description: "");

  void locationPluginMethod() {
    final gelocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(gelocatorChannel, (methodCall) async {
      if (methodCall.method == "getCurrentPosition") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void checkNetwork() {
    final connectivityChannel =
        MethodChannel("dev.fluttercommunity.plus/connectivity");

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(connectivityChannel, (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });

    final networkConnectivityInfoChannel =
        MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(networkConnectivityInfoChannel,
            (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  setUp(() {
    mockRecordPtpMomRepository = MockRecordPtpMomRepository();
    mockPTPMOMMasterDataRepository = MockPTPMOMMasterDataRepository();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockAccountDetailsRepository = MockAccountDetailsRepository();
    mockUnDepositedPaymentsRepository = MockUnDepositedPaymentsRepository();
    mockSystemStatusManager = MockSystemStatusManager();
    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
    mockUserInfoRepository = MockUserInfoRepository();
    recordPtpMomBloc = RecordPtpBloc(
      recordPtpMomRepository: mockRecordPtpMomRepository,
      masterDataRepositoryObj: mockPTPMOMMasterDataRepository,
      accountDetailsRepository: mockAccountDetailsRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      unDepositedPaymentsRepository: mockUnDepositedPaymentsRepository,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      systemStatusManager: mockSystemStatusManager,
      storage: mockStorage,
      remoteConfigRepository: MockRemoteConfigRepository(),
      configMasterDataRepository: mockConfigMasterDataRepository,
    );
    recordPtpMomBloc.recordPtpMomEntity = RecordPtpEntity();
    recordPtpMomBloc.recordPtpMomEntity.modeOfContact = modeOfContact;
    recordPtpMomBloc.recordPtpMomEntity.longitude = 0.0;
    recordPtpMomBloc.recordPtpMomEntity.longitude = 0.0;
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
    recordPtpMomBloc.recordPtpMomEntity.vehicleWithEntities =
        vehicleWithDataEntity;
    recordPtpMomBloc.recordPtpMomEntity.selectedVehicleImages = vehicleImages;
    recordPtpMomBloc.recordPtpMomEntity.selectedConsentLetterImages =
        selectedConsentLetterImages;
    recordPtpMomBloc.recordPtpMomEntity.proofOfVisitEntities =
        proofOfVisitDataEntity;
    recordPtpMomBloc.recordPtpMomEntity.selectedInsuranceClaimFormImages =
        selectedInsuranceClaimFormImages;
    recordPtpMomBloc.recordPtpMomEntity.selectedProofOfImages =
        selectedProofOfImages;
    recordPtpMomBloc.recordPtpMomEntity.selectedFIRImages = selectedFIRImages;
    recordPtpMomBloc.recordPtpMomEntity.personContactedEntities =
        personContactedDataEntity;
    locationPluginMethod();
    checkNetwork();
  });

  void setFormData() {
    recordPtpMomBloc.recordPtpMomEntity.amount = amount;
    recordPtpMomBloc.recordPtpMomEntity.date = date;
    recordPtpMomBloc.recordPtpMomEntity.time = time;
    recordPtpMomBloc.recordPtpMomEntity.comments = comments;
    recordPtpMomBloc.recordPtpMomEntity.mentionText = mentionText;
  }

  Map<String, dynamic> getDialogData(
      String? dispositionName, DateTime? selectedDate) {
    String? selectedDateString =
        date_time_helper.DateTimeHelper.changeDateFormatRecordPtpPopup(
            selectedDate);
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

  void setDialogData({String? status = "", String? errorMessage = ""}) {
    switch (status) {
      case "success":
        Map<String, dynamic> map = getDialogData(
            recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity?.name,
            recordPtpMomBloc.recordPtpMomEntity.date);
        successRecordPtpMomAlert = RecordPtpAlert(
            title: map[kTitle],
            description: map[kDesc],
            image: AppAsset.document_success);
        break;
      case "failure":
        failureRecordPtpMomAlert = RecordPtpAlert(
            title: kPtpSubmitFailureMessage,
            description: errorMessage ?? "",
            image: AppAsset.document_failed);
    }
  }

  group("RecordPtpMomBloc", () {
    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as modeOfContact", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.modeOfContact,
          selectModeOfContact: selectModeOfContact));
      final expectedStates = [
        RecordPtpDataState(
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as calender date", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.calenderDate,
          calenderDate: "10/11/2024"));
      final expectedStates = [
        RecordPtpDataState(
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as address", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.address,
      ));
      final expectedStates = [
        RecordPtpDataState(
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    //TODO: We need to fix

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as contact", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.contact,
      ));
      final expectedStates = [
        RecordPtpDataState(
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as Consent Letter Images", () async {
      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
          selectField: RecordPtpFieldSelect.consentLetterImages,
          selectedConsentLetterImages: selectedConsentLetterImages));
      final expectedStates = [
        RecordPtpDataState(
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as promiseToPayCall and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as promiseToPayWalkInBranchCall and success result",
        () async {
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPayBranch, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as followupCall and success result", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kFollowUp, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as promiseToPayVisit and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as promiseToPayWalkInBranchVisit and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPayBranch, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as followupVisit and success result",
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
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as customerNonContactableCall and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerNonContactble, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as customerNonContactableVisit"
        "with SubDisposition is DoorLocked and success result", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerNonContactble, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
      ConfigurationsDataCommonEntity personContactedEntity =
          ConfigurationsDataCommonEntity(kOther);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          userInfoEntity: UserInfoEntity(),
          submitButtonEnable: false,
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          userInfoEntity: UserInfoEntity(),
          submitButtonEnable: true,
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as customerNonContactableVisit and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerNonContactble, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          userInfoEntity: UserInfoEntity(),
          submitButtonEnable: false,
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as CustomerReadyToSettle Call and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerReadyToSettle, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as CustomerReadyToSettle Visit and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerReadyToSettle, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as customerNonContactableVisit and fail result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCustomerNonContactble, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: failure);
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: failureRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.loading);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as canNotPayCall and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as canNotPayVisit"
        "with SubDisposition is and InsuranceClaimPending success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kInsuranceClaimPending, "", "", 0, false, false, false);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as canNotPayVisit and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as willNotPayCall and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as willNotPayVisit and success result",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          subDispositionEntity;
      recordPtpMomBloc.recordPtpMomEntity.selectPersonContactedEntity =
          personContactedEntity;
      recordPtpMomBloc.recordPtpMomEntity.latitude = 13.0;
      recordPtpMomBloc.recordPtpMomEntity.longitude = 13.0;

      setFormData();
      setDialogData(status: success);
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "", superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          showLoader: true,
          submitButtonEnable: false,
          userInfoEntity: UserInfoEntity(),
          ptpMomState: RecordPtpStateStatus.loading);
      var updatedState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: successRecordPtpMomAlert,
          ptpMomState: RecordPtpStateStatus.submittedSuccessfully);
      final expectedStates = [loadingState, updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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

      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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

      recordPtpMomBloc.add(RecordPtpFieldChangeEvent(
        selectField: RecordPtpFieldSelect.supervisorVisit,
        isSupervisorVisit: isRequestForSupervisorVisit,
      ));
      final expectedStates = [
        RecordPtpDataState(
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
          SubDispositionDataOfflineModelEntity(
              kInsuranceClaimPending, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayVisit"
        "with SubDisposition is InsuranceClaimRejected", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kInsuranceClaimRejected, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
          SubDispositionDataOfflineModelEntity(
              kCanNotPayVehicleTheftStolen, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as canNotPayVisit"
        "with SubDisposition is VehicleAccident", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kCanNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kVehicleAccident, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
          SubDispositionDataOfflineModelEntity(
              kVehicleSeizedByGovt, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
          SubDispositionDataOfflineModelEntity(
              kInsuranceClaimPending, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as willNotPayVisit"
        "with SubDisposition is InsuranceClaimRejected", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kInsuranceClaimRejected, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
          SubDispositionDataOfflineModelEntity(
              kWillNotPayVehicleTheftStolen, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldChangeEvent is added "
        "with selectField as supervisorVisit "
        "with RecordPtpWhichForm as willNotPayVisit"
        "with SubDisposition is VehicleAccident", () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kVisit;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kWillNotPay, "", subDispositionDataEntity);
      SubDispositionDataOfflineModelEntity subDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kVehicleAccident, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
          SubDispositionDataOfflineModelEntity(
              kVehicleSeizedByGovt, "", "", 0, false, false, false);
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity)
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity)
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity)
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
            stateCounter: 1,
            ptpMomState: RecordPtpStateStatus.updateField,
            fieldError: fieldError,
            showLoader: false,
            isAddNumber: false,
            isAddAddress: false,
            userInfoEntity: UserInfoEntity(),
            recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpCollectPaymentProceedEvent is added "
        "offlineRestriction with success", () async {
      when(() => mockRecordPtpMomRepository.offlineRestriction())
          .thenAnswer((_) => Future.value(Success(null)));
      when(() => mockRecordPtpMomRepository.checkOnline())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      recordPtpMomBloc.add(RecordPtpCollectPaymentProceedEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
        showLoader: true,
        submitButtonEnable: false,
        ptpMomState: RecordPtpStateStatus.loading,
        userInfoEntity: UserInfoEntity(),
      );

      var successState = recordPtpMomBloc.state.copyWith(
        stateCounter: 0,
        showLoader: false,
        ptpMomState: RecordPtpStateStatus.loading,
        submitButtonEnable: false,
        userInfoEntity: UserInfoEntity(),
        collectPaymentScreenNavigation: true,
      );
      final expectedStates = [loadingState, successState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpCollectPaymentProceedEvent is added "
        "offlineRestriction with failure"
        "exceeds OfflineNoOfRecipeCollectionLimit", () async {
      when(() => mockRecordPtpMomRepository.checkOnline())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomRepository.offlineRestriction())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("ER001", []))));
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      recordPtpMomBloc.add(RecordPtpCollectPaymentProceedEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
        stateCounter: 0,
        showLoader: true,
        ptpMomState: RecordPtpStateStatus.loading,
        submitButtonEnable: false,
        userInfoEntity: UserInfoEntity(),
      );
      var description = "";
      description = kReceiptLimitExceededMsg.replaceAll("{1}",
          "${MasterConfig.dataConfig.kFEsOfflineNoOfRecipeCollectionLimit}");

      var failureState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          submitButtonEnable: true,
          ptpMomState: RecordPtpStateStatus.loading,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: RecordPtpAlert(
            image: AppAsset.withdraw_prompt,
            title: kLimitExceeded,
            description: description,
            isPopToPrevious: false,
          ));
      final expectedStates = [loadingState, failureState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpCollectPaymentProceedEvent is added "
        "offlineRestriction with failure"
        "exceeds OfflineAmountCollectionLimit", () async {
      when(() => mockRecordPtpMomRepository.checkOnline())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomRepository.offlineRestriction())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("ER002", []))));
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      recordPtpMomBloc.add(RecordPtpCollectPaymentProceedEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          submitButtonEnable: false,
          ptpMomState: RecordPtpStateStatus.loading,
          userInfoEntity: UserInfoEntity(),
          showLoader: true);
      var description = "";
      description = kCashLimitExceededMsg.replaceAll("{1}",
          "${MasterConfig.dataConfig.kFEsOfflineAmountCollectionLimit.amountInLacsString()}");

      var failureState = recordPtpMomBloc.state.copyWith(
          stateCounter: 1,
          showLoader: false,
          ptpMomState: RecordPtpStateStatus.loading,
          submitButtonEnable: true,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: RecordPtpAlert(
            image: AppAsset.withdraw_prompt,
            title: kLimitExceeded,
            description: description,
            isPopToPrevious: false,
          ));
      final expectedStates = [loadingState, failureState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpDataState when RecordPtpCollectPaymentProceedEvent is added "
        "offlineRestriction with success SubDisposition DynamicQR", () async {
      when(() => mockRecordPtpMomRepository.checkOnline())
          .thenAnswer((_) => Future.value(false));
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(
              kCollectPayment, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDynamicQR, "", "", 0, false, false, false);
      recordPtpMomBloc.emit(
        recordPtpMomBloc.state
            .copyWith(recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity),
      );

      recordPtpMomBloc.add(RecordPtpCollectPaymentProceedEvent());
      var loadingState = recordPtpMomBloc.state.copyWith(
          stateCounter: 0,
          submitButtonEnable: false,
          ptpMomState: RecordPtpStateStatus.loading,
          userInfoEntity: UserInfoEntity(),
          showLoader: true);
      var alertState = recordPtpMomBloc.state.copyWith(
          showLoader: false,
          stateCounter: 1,
          submitButtonEnable: true,
          ptpMomState: RecordPtpStateStatus.loading,
          userInfoEntity: UserInfoEntity(),
          recordPtpMomAlert: RecordPtpAlert(
            image: AppAsset.withdraw_prompt,
            title: noInternetConnection,
            description: kDynamicQRCodeNotAvailableInOffline,
            isPopToPrevious: false,
          ));
      final expectedStates = [loadingState, alertState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test("should emit state with permission check if restrictions are denied",
        () async {
      // Arrange
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => [
                RestrictionType.mobileData,
                RestrictionType.airplane,
                RestrictionType.gps,
                RestrictionType.autoTimeZone
              ]);
      // Act
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent());
      await untilCalled(() => mockSystemStatusManager.requestAllRestrictions());
      await untilCalled(() =>
          mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions());
      var capturedState = recordPtpMomBloc.state.copyWith(restriction: [
        RestrictionType.mobileData,
        RestrictionType.airplane,
        RestrictionType.gps,
        RestrictionType.autoTimeZone
      ], key: UniqueKey());
      // Assert
      verifyInOrder([
        () => mockSystemStatusManager.requestAllRestrictions(),
        () => mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
      ]);
      expect(capturedState.restriction, isNotEmpty);
      expect(capturedState.key, isA<UniqueKey>());
      expect(capturedState.restriction,
          hasLength(greaterThan(0))); // Expect that the list has elements
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.mobileData));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.airplane));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.gps));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.autoTimeZone));
    });

    test(
        "emit RecordPtpDataState when RecordPtpFieldSubmitEvent is added "
        "with RecordPtpWhichForm as promiseToPayCall and success result and cluster id not null for showBottomSheet",
        () async {
      recordPtpMomBloc.recordPtpMomEntity.selectModeOfContact = kCall;
      var selectDispositionEntity = DispositionDataOfflineModelEntity(
          kPromiseToPay, "", subDispositionDataEntity);
      recordPtpMomBloc.recordPtpMomEntity.selectDispositionEntity =
          selectDispositionEntity;
      setFormData();
      setDialogData(status: success);
      recordPtpMomBloc.recordPtpMomEntity.allocatedAccountEntity =
          AllocatedAccountEntity(
              accountName: "Balram",
              loanAccountNumber: "123456",
              amount: "10000",
              dDate: "23 Sep 2023",
              caseType: CaseType.pd,
              ccReferred: true,
              openingDPD: "10",
              currentDPD: "20",
              clusterId: "12341234");

      recordPtpMomBloc.recordPtpMomEntity.selectedSupervisorVisitStatus = false;
      recordPtpMomBloc.recordPtpMomEntity.superVisorVisitStatus =
          SuperVisorVisitStatusTypes.enable;
      recordPtpMomBloc.recordPtpMomEntity.linkedLoanCount = 2;
      when(() => mockAllocatedAccountsRepository.updateAllocatedAccounts(
              hpaNumber: "123456",
              superVisorVisitStatus: kSuperVisorStatusHide))
          .thenAnswer((_) => Future.value());
      when(() => mockRecordPtpMomRepository.recordPtpMom(
              recordPtpEntity: recordPtpMomBloc.recordPtpMomEntity))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpResponseModel(
                    status: "",
                    recordPtpMomResponseData: RecordPtpMomResponseData())),
              ));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
          Future.value(UserInfoEntity(branchCode: "Code", empCode: "userId")));
      recordPtpMomBloc.add(RecordPtpFieldSubmitEvent(hpaNumber: "123456"));

      var updatedState = recordPtpMomBloc.state.copyWith(
        stateCounter: 0,
        ptpMomState: RecordPtpStateStatus.loading,
        showLoader: true,
        submitButtonEnable: false,
      );
      final expectedStates = [updatedState];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
