import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_proof_of_visit_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_vehicle_with_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/ptp_mom_master_data_repository_impl.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {}

class MockPTPMOMMasterDataDBSource extends Mock
    implements PTPMOMMasterDataDBSource {}

void main() {
  late PTPMOMMasterDataRepositoryImpl repositoryImpl;
  late MockPTPMOMMasterDataApi mockApi;
  late MockPTPMOMMasterDataDBSource mockDBSource;

  setUp(() {
    mockApi = MockPTPMOMMasterDataApi();
    mockDBSource = MockPTPMOMMasterDataDBSource();
    repositoryImpl = PTPMOMMasterDataRepositoryImpl(mockApi, mockDBSource);
  });

  test("fetchPTPMOMMasterDataFromAPI, success case", () async {
    List<SubDispositionDataOfflineModelResp>? subDispositionData = [
      SubDispositionDataOfflineModelResp(
          name: 'Customer not answering call', actionCode: "CNC_NT_ANS_CALL", contactMode: 'Call' )
    ];

    List<DispositionDataOfflineModelResp>? dispositionData = [
      DispositionDataOfflineModelResp(
          name: 'Customer Non Contactable',
          actionCode: "",
          subDispositionData: subDispositionData)
    ];

    List<PTPMOMCommonDataOfflineModelResp>? personContactedData = [
      PTPMOMCommonDataOfflineModelResp(name: 'Customer')
    ];

    List<PTPMOMCommonDataOfflineModelResp>? vehicleWithData = [
      PTPMOMCommonDataOfflineModelResp(name: 'Customer')
    ];

    List<PTPMOMCommonDataOfflineModelResp>? proofOfVisitData = [
      PTPMOMCommonDataOfflineModelResp(name: 'Aadhaar Card')
    ];

    List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [
      SubDispositionDataOfflineModelEntity(
          'Customer not answering call', 'CNC_NT_ANS_CALL','Call')
    ];

    List<DispositionDataOfflineModelEntity> dispositionDataEntity = [
      DispositionDataOfflineModelEntity(
          'Customer Non Contactable','', subDispositionDataEntity)
    ];

    List<PTPMOMCommonDataOfflineModelEntity> personContactedDataEntity = [
      PTPMOMCommonDataOfflineModelEntity('Customer')
    ];

    List<PTPMOMCommonDataOfflineModelEntity> vehicleWithDataEntity = [
      PTPMOMCommonDataOfflineModelEntity('Customer')
    ];
    List<PTPMOMCommonDataOfflineModelEntity> proofOfVisitEntity = [
      PTPMOMCommonDataOfflineModelEntity('Aadhaar Card')
    ];

    var responseModel = PTPMOMMasterDataOfflineDataResp(
        dispositionData: dispositionData,
        personContactedData: personContactedData,
        vehicleWithData: vehicleWithData,
        proofOfVisitData: proofOfVisitData);

    var responseEntity = PTPMOMMasterDataOfflineEntity(dispositionDataEntity,
        personContactedDataEntity, vehicleWithDataEntity,proofOfVisitEntity);

    var response =
        PTPMOMMasterDataOfflineResp(status: "success", data: responseModel);
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeDispositionData(any()))
        .thenAnswer((_) => true);
    when(() => mockDBSource.storePersonContactData(any()))
        .thenAnswer((_) => true);
    when(() => mockDBSource.storeVehicleWithData(any()))
        .thenAnswer((_) => true);
    when(() => mockDBSource.storeProofOfVisitData(any()))
        .thenAnswer((_) => true);

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    when(() => mockDBSource.getPersonContactData()).thenAnswer((_) => []);
    when(() => mockDBSource.getVehicleWithData()).thenAnswer((_) => []);
    when(() => mockDBSource.getProofOfVisitData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storeDispositionData(any()));
    verify(() => mockDBSource.storePersonContactData(any()));
    verify(() => mockDBSource.storeVehicleWithData(any()));
    verify(() => mockDBSource.storeProofOfVisitData(any()));
    expect(result.status, Status.Success);
    expect((result as Success<PTPMOMMasterDataOfflineEntity>).data,
        responseEntity);
  });

  test("fetchPTPMOMMasterDataFromLocalDB, success case", () async {
    List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [
      SubDispositionDataOfflineModelEntity(
          'Customer not answering call','CNC_NT_ANS_CALL', 'Call')
    ];

    List<DispositionDataOfflineModelEntity> dispositionDataEntity = [
      DispositionDataOfflineModelEntity(
          'Customer Non Contactable','CNC_NT_ANS_CALL', subDispositionDataEntity)
    ];

    List<PTPMOMCommonDataOfflineModelEntity> personContactedDataEntity = [
      PTPMOMCommonDataOfflineModelEntity('Customer')
    ];

    List<PTPMOMCommonDataOfflineModelEntity> vehicleWithDataEntity = [
      PTPMOMCommonDataOfflineModelEntity('Customer')
    ];
    List<PTPMOMCommonDataOfflineModelEntity> proofOfVisitEntity = [
      PTPMOMCommonDataOfflineModelEntity('Aadhaar Card')
    ];

    var responseEntity = PTPMOMMasterDataOfflineEntity(dispositionDataEntity,
        personContactedDataEntity, vehicleWithDataEntity,proofOfVisitEntity);

    List<PTPMOMSubDispositionDataDB> subDispositionDB = [
      PTPMOMSubDispositionDataDB('1', 'Customer not answering call','CNC_NT_ANS_CALL', 'Call')
    ];

    List<PTPMOMDispositionDataDB> dispositionDB = [
      PTPMOMDispositionDataDB('1', 'Customer Non Contactable','CNC_NT_ANS_CALL',
          subDispositionData: subDispositionDB)
    ];

    List<PersonContactDataDB> personContactDb = [
      PersonContactDataDB('1', 'Customer')
    ];

    List<vehicleWithDataDB> vehicleWithDataDBDb = [
      vehicleWithDataDB('1', 'Customer')
    ];

    List<ProofOfVisitDataDB> proofOfVisitDataDB = [
      ProofOfVisitDataDB('1', 'Aadhaar Card')
    ];

    when(() => mockDBSource.getDispositionData())
        .thenAnswer((_) => dispositionDB);
    when(() => mockDBSource.getPersonContactData())
        .thenAnswer((_) => personContactDb);
    when(() => mockDBSource.getVehicleWithData())
        .thenAnswer((_) => vehicleWithDataDBDb);
    when(() => mockDBSource.getProofOfVisitData())
        .thenAnswer((_) => proofOfVisitDataDB);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();

    expect(result.status, Status.Success);
    expect((result as Success<PTPMOMMasterDataOfflineEntity>).data,
        responseEntity);
  });

  void getPTPMOMResponseData() {
    List<SubDispositionDataOfflineModelResp>? subDispositionData = [
      SubDispositionDataOfflineModelResp(
          name: 'Customer not answering call', contactMode: 'Call', actionCode: "CNC_NT_ANS_CALL")
    ];

    List<DispositionDataOfflineModelResp>? dispositionData = [
      DispositionDataOfflineModelResp(
          name: 'Customer Non Contactable',
          subDispositionData: subDispositionData, actionCode: "CNC_NT_ANS_CALL")
    ];

    List<PTPMOMCommonDataOfflineModelResp>? personContactedData = [
      PTPMOMCommonDataOfflineModelResp(name: 'Customer')
    ];

    List<PTPMOMCommonDataOfflineModelResp>? vehicleWithData = [
      PTPMOMCommonDataOfflineModelResp(name: 'Customer')
    ];

    List<PTPMOMCommonDataOfflineModelResp>? proofOfVisitData = [
      PTPMOMCommonDataOfflineModelResp(name: 'Aadhaar Card')
    ];

    var responseModel = PTPMOMMasterDataOfflineDataResp(
        dispositionData: dispositionData,
        personContactedData: personContactedData,
        vehicleWithData: vehicleWithData,
        proofOfVisitData: proofOfVisitData);

    var response =
        PTPMOMMasterDataOfflineResp(status: "success", data: responseModel);
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(response));

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    when(() => mockDBSource.getPersonContactData()).thenAnswer((_) => []);
    when(() => mockDBSource.getVehicleWithData()).thenAnswer((_) => []);
    when(() => mockDBSource.getProofOfVisitData()).thenAnswer((_) => []);
  }

  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For PTPMOMMasterDataDB",
      () async {
    getPTPMOMResponseData();
    when(() => mockDBSource.storeDispositionData(any()))
        .thenAnswer((_) => false);
    when(() => mockDBSource.storePersonContactData(any()))
        .thenAnswer((_) => false);
    when(() => mockDBSource.storeVehicleWithData(any()))
        .thenAnswer((_) => false);
    when(() => mockDBSource.storeProofOfVisitData(any()))
        .thenAnswer((_) => false);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storeDispositionData(any()));
    verify(() => mockDBSource.storePersonContactData(any()));
    verify(() => mockDBSource.storeVehicleWithData(any()));
    verify(() => mockDBSource.storeProofOfVisitData(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Disposition PersonContacted VehicleWith ProofOfVisit  Data Storage Failure");
  });

  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For DispositionDataDB",
      () async {
    getPTPMOMResponseData();
    when(() => mockDBSource.storeDispositionData(any()))
        .thenAnswer((_) => false);
    when(() => mockDBSource.storePersonContactData(any()))
        .thenAnswer((_) => true);
    when(() => mockDBSource.storeVehicleWithData(any()))
        .thenAnswer((_) => true);
    when(() => mockDBSource.storeProofOfVisitData(any()))
        .thenAnswer((_) => true);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storeDispositionData(any()));
    verify(() => mockDBSource.storePersonContactData(any()));
    verify(() => mockDBSource.storeVehicleWithData(any()));
    verify(() => mockDBSource.storeProofOfVisitData(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Disposition  Data Storage Failure");
  });

  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For PersonContactDataDB",
          () async {
        getPTPMOMResponseData();
        when(() => mockDBSource.storeDispositionData(any()))
            .thenAnswer((_) => true);
        when(() => mockDBSource.storePersonContactData(any()))
            .thenAnswer((_) => false);
        when(() => mockDBSource.storeVehicleWithData(any()))
            .thenAnswer((_) => true);
        when(() => mockDBSource.storeProofOfVisitData(any()))
            .thenAnswer((_) => true);
        // Act
        Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
        // Expect
        verify(() => mockDBSource.storeDispositionData(any()));
        verify(() => mockDBSource.storePersonContactData(any()));
        verify(() => mockDBSource.storeVehicleWithData(any()));
        verify(() => mockDBSource.storeProofOfVisitData(any()));
        expect(result.status, Status.Failure);
        expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
            "PersonContacted  Data Storage Failure");
      });


  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For VehicleWithDataDB",
          () async {
        getPTPMOMResponseData();
        when(() => mockDBSource.storeDispositionData(any()))
            .thenAnswer((_) => true);
        when(() => mockDBSource.storePersonContactData(any()))
            .thenAnswer((_) => true);
        when(() => mockDBSource.storeVehicleWithData(any()))
            .thenAnswer((_) => false);
        when(() => mockDBSource.storeProofOfVisitData(any()))
            .thenAnswer((_) => true);
        // Act
        Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
        // Expect
        verify(() => mockDBSource.storeDispositionData(any()));
        verify(() => mockDBSource.storePersonContactData(any()));
        verify(() => mockDBSource.storeVehicleWithData(any()));
        verify(() => mockDBSource.storeProofOfVisitData(any()));
        expect(result.status, Status.Failure);
        expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
            "VehicleWith  Data Storage Failure");
      });

  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For ProofOfVisitDataDB",
          () async {
        getPTPMOMResponseData();
        when(() => mockDBSource.storeDispositionData(any()))
            .thenAnswer((_) => true);
        when(() => mockDBSource.storePersonContactData(any()))
            .thenAnswer((_) => true);
        when(() => mockDBSource.storeVehicleWithData(any()))
            .thenAnswer((_) => true);
        when(() => mockDBSource.storeProofOfVisitData(any()))
            .thenAnswer((_) => false);
        // Act
        Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
        // Expect
        verify(() => mockDBSource.storeDispositionData(any()));
        verify(() => mockDBSource.storePersonContactData(any()));
        verify(() => mockDBSource.storeVehicleWithData(any()));
        verify(() => mockDBSource.storeProofOfVisitData(any()));
        expect(result.status, Status.Failure);
        expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
            "ProofOfVisit  Data Storage Failure");
      });

  test("fetchPTPMOMMasterDataFromAPI, failure => Not Sure", () async {
    var responseModel = PTPMOMMasterDataOfflineDataResp(
        dispositionData: [], personContactedData: [], vehicleWithData: []);
    // Arrange
    var response =
        PTPMOMMasterDataOfflineResp(status: "failure", data: responseModel);
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(response));

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    when(() => mockDBSource.getPersonContactData()).thenAnswer((_) => []);
    when(() => mockDBSource.getVehicleWithData()).thenAnswer((_) => []);
    when(() => mockDBSource.getProofOfVisitData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Not Sure please debug");
  });

  test("fetchPTPMOMMasterDataFromAPI, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => throw Exception("Api Error"));

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    when(() => mockDBSource.getPersonContactData()).thenAnswer((_) => []);
    when(() => mockDBSource.getVehicleWithData()).thenAnswer((_) => []);
    when(() => mockDBSource.getProofOfVisitData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Exception: Api Error");
  });

  test("fetchPTPMOMMasterDataFromAPI, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => throw Error());

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    when(() => mockDBSource.getPersonContactData()).thenAnswer((_) => []);
    when(() => mockDBSource.getVehicleWithData()).thenAnswer((_) => []);
    when(() => mockDBSource.getProofOfVisitData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Instance of 'Error'");
  });
}
