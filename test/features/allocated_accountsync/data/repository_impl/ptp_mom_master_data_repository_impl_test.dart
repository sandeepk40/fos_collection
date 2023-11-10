import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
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
          name: 'Customer not answering call', contactMode: 'Call')
    ];

    List<DispositionDataOfflineModelResp>? dispositionData = [
      DispositionDataOfflineModelResp(
          name: 'Customer Non Contactable',
          subDispositionData: subDispositionData)
    ];

    List<PersonContactedDataOfflineModelResp>? personContactedData = [
      PersonContactedDataOfflineModelResp(name: 'Customer')
    ];

    List<PersonContactedDataOfflineModelResp>? vehicleWithData = [
      PersonContactedDataOfflineModelResp(name: 'Customer')
    ];

    List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [
      SubDispositionDataOfflineModelEntity(
          'Customer not answering call', 'Call')
    ];

    List<DispositionDataOfflineModelEntity> dispositionDataEntity = [
      DispositionDataOfflineModelEntity(
          'Customer Non Contactable', subDispositionDataEntity)
    ];

    List<PersonContactedDataOfflineModelEntity> personContactedDataEntity = [
      PersonContactedDataOfflineModelEntity('Customer')
    ];

    List<PersonContactedDataOfflineModelEntity> vehicleWithDataEntity = [
      PersonContactedDataOfflineModelEntity('Customer')
    ];

    var responseModel = PTPMOMMasterDataOfflineDataResp(
        dispositionData: dispositionData,
        personContactedData: personContactedData,
        vehicleWithData: vehicleWithData);

    var responseEntity = PTPMOMMasterDataOfflineEntity(dispositionDataEntity,
        personContactedDataEntity, vehicleWithDataEntity);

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

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    when(() => mockDBSource.getPersonContactData()).thenAnswer((_) => []);
    when(() => mockDBSource.getVehicleWithData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storeDispositionData(any()));
    verify(() => mockDBSource.storePersonContactData(any()));
    verify(() => mockDBSource.storeVehicleWithData(any()));
    expect(result.status, Status.Success);
    expect((result as Success<PTPMOMMasterDataOfflineEntity>).data,
        responseEntity);
  });

  test("fetchPTPMOMMasterDataFromLocalDB, success case", () async {
    List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [
      SubDispositionDataOfflineModelEntity(
          'Customer not answering call', 'Call')
    ];

    List<DispositionDataOfflineModelEntity> dispositionDataEntity = [
      DispositionDataOfflineModelEntity(
          'Customer Non Contactable', subDispositionDataEntity)
    ];

    List<PersonContactedDataOfflineModelEntity> personContactedDataEntity = [
      PersonContactedDataOfflineModelEntity('Customer')
    ];

    List<PersonContactedDataOfflineModelEntity> vehicleWithDataEntity = [
      PersonContactedDataOfflineModelEntity('Customer')
    ];

    var responseEntity = PTPMOMMasterDataOfflineEntity(dispositionDataEntity,
        personContactedDataEntity, vehicleWithDataEntity);

    List<PTPMOMSubDispositionDataDB> subDispositionDB = [
      PTPMOMSubDispositionDataDB('1', 'Customer not answering call', 'Call')
    ];

    List<PTPMOMDispositionDataDB> dispositionDB = [
      PTPMOMDispositionDataDB('1', 'Customer Non Contactable',
          subDispositionData: subDispositionDB)
    ];

    List<PersonContactDataDB> personContactDb = [
      PersonContactDataDB('1', 'Customer')
    ];

    List<vehicleWithDataDB> vehicleWithDataDBDb = [
      vehicleWithDataDB('1', 'Customer')
    ];

    when(() => mockDBSource.getDispositionData())
        .thenAnswer((_) => dispositionDB);
    when(() => mockDBSource.getPersonContactData())
        .thenAnswer((_) => personContactDb);
    when(() => mockDBSource.getVehicleWithData())
        .thenAnswer((_) => vehicleWithDataDBDb);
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
          name: 'Customer not answering call', contactMode: 'Call')
    ];

    List<DispositionDataOfflineModelResp>? dispositionData = [
      DispositionDataOfflineModelResp(
          name: 'Customer Non Contactable',
          subDispositionData: subDispositionData)
    ];

    List<PersonContactedDataOfflineModelResp>? personContactedData = [
      PersonContactedDataOfflineModelResp(name: 'Customer')
    ];

    List<PersonContactedDataOfflineModelResp>? vehicleWithData = [
      PersonContactedDataOfflineModelResp(name: 'Customer')
    ];

    var responseModel = PTPMOMMasterDataOfflineDataResp(
        dispositionData: dispositionData,
        personContactedData: personContactedData,
        vehicleWithData: vehicleWithData);

    var response =
        PTPMOMMasterDataOfflineResp(status: "success", data: responseModel);
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(response));

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    when(() => mockDBSource.getPersonContactData()).thenAnswer((_) => []);
    when(() => mockDBSource.getVehicleWithData()).thenAnswer((_) => []);
  }

  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For DispositionDataDB",
      () async {
    getPTPMOMResponseData();
    when(() => mockDBSource.storeDispositionData(any()))
        .thenAnswer((_) => false);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storeDispositionData(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Disposition Data Storage Failure");
  });

  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For PersonContactDataDB",
      () async {
    getPTPMOMResponseData();
    when(() => mockDBSource.storeDispositionData(any()))
        .thenAnswer((_) => true);
    when(() => mockDBSource.storePersonContactData(any()))
        .thenAnswer((_) => false);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storePersonContactData(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "PersonContacted Data Storage Failure");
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
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storeVehicleWithData(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "VehicleWith Data Storage Failure");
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
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Instance of 'Error");
  });
}
