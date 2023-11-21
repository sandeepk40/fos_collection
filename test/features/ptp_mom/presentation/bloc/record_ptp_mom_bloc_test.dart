import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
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

void main() {
  late MockRecordPtpMomRepository mockRecordPtpMomRepository;
  late RecordPtpMomBloc recordPtpMomBloc;
  late MockPTPMOMMasterDataRepository mockPTPMOMMasterDataRepository;

  setUp(() {
    mockRecordPtpMomRepository = MockRecordPtpMomRepository();
    mockPTPMOMMasterDataRepository = MockPTPMOMMasterDataRepository();
    recordPtpMomBloc =
        RecordPtpMomBloc(recordPtpMomRepository: mockRecordPtpMomRepository);
  });

  tearDown(() {
    recordPtpMomBloc.close();
  });

  List<DispositionDataOfflineModelEntity> dispositionDataEntity = [];
  List<PersonContactedDataOfflineModelEntity> personContactedDataEntity = [];
  List<PersonContactedDataOfflineModelEntity> vehicleWithDataEntity = [];
  List<ContactAddressEntity> addressEntities = [];
  List<ContactNumberEntity> contactEntities = [];

  ContactAddressEntity contactAddressEntity = ContactAddressEntity();
  addressEntities.add(contactAddressEntity);
  ContactNumberEntity contactNumberEntity = ContactNumberEntity();
  contactEntities.add(contactNumberEntity);

  List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [];
  SubDispositionDataOfflineModelEntity subDispositionEntity =
      SubDispositionDataOfflineModelEntity("name", "contactMode");
  subDispositionDataEntity.add(subDispositionEntity);
  DispositionDataOfflineModelEntity dispositionEntity =
      DispositionDataOfflineModelEntity("name", subDispositionDataEntity);
  dispositionDataEntity.add(dispositionEntity);

  PersonContactedDataOfflineModelEntity personContactedEntity =
      PersonContactedDataOfflineModelEntity("name");
  personContactedDataEntity.add(personContactedEntity);
  vehicleWithDataEntity.add(personContactedEntity);

  List<XFile> vehicleImages = [];

  final String selectModeOfContact = "modeOfContact";
  final double amount = 10.00;
  final DateTime date = DateTime.now();
  final String time = "10:00";
  final String selectHaveSeen = "";
  final String comments = "";

  group("RecordPtpMomBloc", () {
    test(
        "verify emit PtpMomFieldChangeState when PtpMomMasterDataEvent is added",
        () async {
      when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
          .thenAnswer((_) => Future.value(
                Success(PTPMOMMasterDataOfflineEntity(dispositionDataEntity,
                    personContactedDataEntity, vehicleWithDataEntity)),
              ));
      recordPtpMomBloc.add(PtpMomMasterDataEvent());
      await untilCalled(
          () => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());

      verify(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomMasterDataEvent is added "
        "with success result", () async {
      when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
          .thenAnswer((_) => Future.value(
                Success(PTPMOMMasterDataOfflineEntity(dispositionDataEntity,
                    personContactedDataEntity, vehicleWithDataEntity)),
              ));
      recordPtpMomBloc.add(PtpMomMasterDataEvent());
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomMasterDataEvent is added "
        "with fail result", () async {
      when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      recordPtpMomBloc.add(PtpMomMasterDataEvent());
      final expectedStates = [];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "verify emit PtpMomFieldChangeState when OnSearchIconTapEvent is added "
        "with success result", () async {
      when(() => mockRecordPtpMomRepository
              .searchAccountDetailsHpaNumber(hpaNumber: any()))
          .thenAnswer((_) => Future.value(
                Success(HpaNumberEntity()),
              ));
      recordPtpMomBloc.add(OnSearchIconTapEvent());

      await untilCalled(() => mockRecordPtpMomRepository
          .searchAccountDetailsHpaNumber(hpaNumber: any()));

      verify(() => mockRecordPtpMomRepository.searchAccountDetailsHpaNumber(
          hpaNumber: any()));
    });

    test(
        "emit PtpMomFieldChangeState when OnSearchIconTapEvent is added "
        "with success result", () async {
      when(() => mockRecordPtpMomRepository
              .searchAccountDetailsHpaNumber(hpaNumber: ""))
          .thenAnswer((_) => Future.value(
                Success(HpaNumberEntity()),
              ));
      recordPtpMomBloc.add(OnSearchIconTapEvent());
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit RecordPtpAccountDetailsFailedState when OnSearchIconTapEvent is added "
        "with fail result", () async {
      when(() => mockRecordPtpMomRepository
              .searchAccountDetailsHpaNumber(hpaNumber: ""))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      recordPtpMomBloc.add(OnSearchIconTapEvent());
      final expectedStates = [
        RecordPtpAccountDetailsFailedState(""),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as modeOfContact", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.modeOfContact,
          selectModeOfContact: selectModeOfContact));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectModeOfContact: selectModeOfContact,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as personContacted", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.personContacted,
          selectPersonContactedEntity: personContactedEntity));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectPersonContactedEntity: personContactedEntity,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as disposition", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.disposition,
          selectDispositionEntity: dispositionEntity));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectDispositionEntity: dispositionEntity,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as subDisposition", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.subDisposition,
          selectSubDispositionEntity: subDispositionEntity));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectSubDispositionEntity: subDispositionEntity,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as amount", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.amount, amount: amount));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            amount: amount,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as date", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.date, date: date));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            date: date,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as time", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.time, time: time));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            time: time,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as address", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.address,
          selectAddressEntity: contactAddressEntity));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectAddressEntity: contactAddressEntity,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as contact", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.contact,
          selectContactEntity: contactNumberEntity));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectContactEntity: contactNumberEntity,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as haveYouSeen", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.haveYouSeen,
          selectHaveSeenOption: selectHaveSeen));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectedVehicleSeenOption: selectHaveSeen,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as vehicleWith", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.vehicleWith,
          selectVehicleEntity: personContactedEntity));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectVehicleWithEntity: personContactedEntity,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: []),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as vehicleImages", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.vehicleImages,
          selectedVehicleImages: vehicleImages));
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            selectedVehicleImages: vehicleImages,
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomFieldChangeEvent is added "
        "with selectField as comments", () async {
      recordPtpMomBloc.add(PtpMomFieldChangeEvent(
          selectField: PtpMomFieldSelect.comments, comments: comments));
      final expectedStates = [
        PtpMomFieldChangeState(
          modeOfContact: [],
          comments: comments,
          addressEntities: addressEntities,
          personContactedEntities: personContactedDataEntity,
          dispositionEntities: dispositionDataEntity,
          subDispositionEntities: subDispositionDataEntity,
          contactEntities: contactEntities,
          vehicleWithEntities: vehicleWithDataEntity,
          selectedVehicleImages: [],
        ),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
        "with PtpMomWhichForm as promiseToPayCall and success result",
        () async {
      when(() => recordPtpMomBloc.recordPtpMomEntity.whichFormCase())
          .thenReturn(PtpMomWhichForm.promiseToPayCall);
      when(() => mockRecordPtpMomRepository
              .recordPtpMom(recordPtpMomRequestModel: any()))
          .thenAnswer((_) => Future.value(
                Success(RecordPtpMomResponseModel(status: "")),
              ));
      recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: [],
            showLoader: true),
        PtpMomFieldChangeState(
            modeOfContact: [],
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: [],
            showLoader: false),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
            "with PtpMomWhichForm as promiseToPayWalkInBranchCall and success result",
            () async {
          when(() => recordPtpMomBloc.recordPtpMomEntity.whichFormCase())
              .thenReturn(PtpMomWhichForm.promiseToPayWalkInBranchCall);
          when(() => mockRecordPtpMomRepository
              .recordPtpMom(recordPtpMomRequestModel: any()))
              .thenAnswer((_) => Future.value(
            Success(RecordPtpMomResponseModel(status: "")),
          ));
          recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
          final expectedStates = [
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: true),
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: false),
          ];
          expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
        });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
            "with PtpMomWhichForm as followupCall and success result",
            () async {
          when(() => recordPtpMomBloc.recordPtpMomEntity.whichFormCase())
              .thenReturn(PtpMomWhichForm.followupCall);
          when(() => mockRecordPtpMomRepository
              .recordPtpMom(recordPtpMomRequestModel: any()))
              .thenAnswer((_) => Future.value(
            Success(RecordPtpMomResponseModel(status: "")),
          ));
          recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
          final expectedStates = [
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: true),
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: false),
          ];
          expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
        });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
            "with PtpMomWhichForm as promiseToPayVisit and success result",
            () async {
          when(() => recordPtpMomBloc.recordPtpMomEntity.whichFormCase())
              .thenReturn(PtpMomWhichForm.promiseToPayVisit);
          when(() => mockRecordPtpMomRepository
              .recordPtpMom(recordPtpMomRequestModel: any()))
              .thenAnswer((_) => Future.value(
            Success(RecordPtpMomResponseModel(status: "")),
          ));
          recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
          final expectedStates = [
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: true),
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: false),
          ];
          expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
        });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
            "with PtpMomWhichForm as promiseToPayWalkInBranchVisit and success result",
            () async {
          when(() => recordPtpMomBloc.recordPtpMomEntity.whichFormCase())
              .thenReturn(PtpMomWhichForm.promiseToPayWalkInBranchVisit);
          when(() => mockRecordPtpMomRepository
              .recordPtpMom(recordPtpMomRequestModel: any()))
              .thenAnswer((_) => Future.value(
            Success(RecordPtpMomResponseModel(status: "")),
          ));
          recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
          final expectedStates = [
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: true),
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: false),
          ];
          expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
        });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
            "with PtpMomWhichForm as followupVisit and success result",
            () async {
          when(() => recordPtpMomBloc.recordPtpMomEntity.whichFormCase())
              .thenReturn(PtpMomWhichForm.followupVisit);
          when(() => mockRecordPtpMomRepository
              .recordPtpMom(recordPtpMomRequestModel: any()))
              .thenAnswer((_) => Future.value(
            Success(RecordPtpMomResponseModel(status: "")),
          ));
          recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
          final expectedStates = [
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: true),
            PtpMomFieldChangeState(
                modeOfContact: [],
                addressEntities: addressEntities,
                personContactedEntities: personContactedDataEntity,
                dispositionEntities: dispositionDataEntity,
                subDispositionEntities: subDispositionDataEntity,
                contactEntities: contactEntities,
                vehicleWithEntities: vehicleWithDataEntity,
                selectedVehicleImages: [],
                showLoader: false),
          ];
          expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
        });

    test(
        "emit PtpMomFieldChangeState when PtpMomSubmitFieldEvent is added "
        "with fail result and errorMessage", () async {
      when(() => recordPtpMomBloc.validateFields()).thenReturn(true);
      when(() => mockRecordPtpMomRepository
              .recordPtpMom(recordPtpMomRequestModel: any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      recordPtpMomBloc.add(PtpMomSubmitFieldEvent());
      final expectedStates = [
        PtpMomFieldChangeState(
            modeOfContact: [],
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: [],
            showLoader: true),
        PtpMomFieldChangeState(
            modeOfContact: [],
            addressEntities: addressEntities,
            personContactedEntities: personContactedDataEntity,
            dispositionEntities: dispositionDataEntity,
            subDispositionEntities: subDispositionDataEntity,
            contactEntities: contactEntities,
            vehicleWithEntities: vehicleWithDataEntity,
            selectedVehicleImages: [],
            showLoader: false),
      ];
      expectLater(recordPtpMomBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
