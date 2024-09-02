import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_receipt_no_db.dart";
import "package:database/collection/data_sync/tables/ptp_mom_config_collections_data_db.dart";
import "package:database/collection/data_sync/tables/ptp_mom_disposition_data_db.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/ptp_mom_config_collections_data_response.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/payment/data/model/receipt_number_res_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../mock_data/mock_inbound_sync.dart";

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {}

class MockPTPMOMMasterDataDBSource extends Mock
    implements PTPMOMMasterDataDBSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  late PTPMOMMasterDataRepositoryImpl repositoryImpl;
  late MockPTPMOMMasterDataApi mockApi;
  late MockPTPMOMMasterDataDBSource mockDBSource;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;

  setUp(() {
    mockApi = MockPTPMOMMasterDataApi();
    mockDBSource = MockPTPMOMMasterDataDBSource();
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    repositoryImpl = PTPMOMMasterDataRepositoryImpl(
      ptpMomMasterDataApi: mockApi,
      dataSource: mockDBSource,
      networkInfo: mockNetworkConnectivityInfo,
    );
  });

  test("fetchPTPMOMMasterDataFromAPI, success case", () async {
    List<SubDispositionDataOfflineModelResp>? subDispositionData = [
      SubDispositionDataOfflineModelResp(
        name: "Customer not answering call",
        actionCode: "CNC_NT_ANS_CALL",
        contactMode: "Call",
        autoFollowupDays: 0,
        autoFollowupMonthEnd: false,
        autoFollowupUnpaid: false,
        enableSupervisorFlag: false,
      )
    ];

    List<DispositionDataOfflineModelResp>? dispositionData = [
      DispositionDataOfflineModelResp(
          name: "Customer Non Contactable",
          actionCode: "",
          subDispositionData: subDispositionData)
    ];

    List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [
      SubDispositionDataOfflineModelEntity("Customer not answering call",
          "CNC_NT_ANS_CALL", "Call", 0, false, false, false)
    ];

    List<DispositionDataOfflineModelEntity> dispositionDataEntity = [
      DispositionDataOfflineModelEntity(
          "Customer Non Contactable", "", subDispositionDataEntity)
    ];

    var responseEntity = PTPMOMMasterDataOfflineEntity(dispositionDataEntity);

    var response = PTPMOMMasterDataOfflineResp(
        status: "success", dispositionData: dispositionData);
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeDispositionData(any()))
        .thenAnswer((_) => true);

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    verify(() => mockDBSource.storeDispositionData(any()));
    expect(result.status, Status.Success);
    expect((result as Success<PTPMOMMasterDataOfflineEntity>).data,
        responseEntity);
  });

  test("fetchPTPMOMMasterDataFromLocalDB, success case", () async {
    List<SubDispositionDataOfflineModelEntity> subDispositionDataEntity = [
      SubDispositionDataOfflineModelEntity("Customer not answering call",
          "CNC_NT_ANS_CALL", "Call", 0, false, false, false)
    ];

    List<DispositionDataOfflineModelEntity> dispositionDataEntity = [
      DispositionDataOfflineModelEntity("Customer Non Contactable",
          "CNC_NT_ANS_CALL", subDispositionDataEntity)
    ];

    var responseEntity = PTPMOMMasterDataOfflineEntity(dispositionDataEntity);

    List<PTPMOMSubDispositionDataDB> subDispositionDB = [
      PTPMOMSubDispositionDataDB("1", "Customer not answering call",
          "CNC_NT_ANS_CALL", "Call", 0, false, false, false)
    ];

    List<PTPMOMDispositionDataDB> dispositionDB = [
      PTPMOMDispositionDataDB(
          "1", "Customer Non Contactable", "CNC_NT_ANS_CALL",
          subDispositionData: subDispositionDB)
    ];

    when(() => mockDBSource.getDispositionData())
        .thenAnswer((_) => dispositionDB);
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
        name: "Customer not answering call",
        contactMode: "Call",
        actionCode: "CNC_NT_ANS_CALL",
        autoFollowupDays: 0,
        autoFollowupMonthEnd: false,
        autoFollowupUnpaid: false,
        enableSupervisorFlag: false,
      )
    ];

    List<DispositionDataOfflineModelResp>? dispositionData = [
      DispositionDataOfflineModelResp(
          name: "Customer Non Contactable",
          subDispositionData: subDispositionData,
          actionCode: "CNC_NT_ANS_CALL")
    ];

    var response = PTPMOMMasterDataOfflineResp(
        status: "success", dispositionData: dispositionData);
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(response));

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
  }

  test(
      "fetchPTPMOMMasterDataFromAPI, failure => Storage Failure For PTPMOMMasterDataDB",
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
        kDispositionStorageFailure);
  });

  //TODO:- Need to Fix it Firebase issue
  /*test("fetchPTPMOMMasterDataFromAPI, failure => Technical error occurred",
      () async {
    // Arrange
    var response =
        PTPMOMMasterDataOfflineResp(status: "failure", dispositionData: []);
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(response));

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);

    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Technical error occurred");
  });*/

  test("fetchPTPMOMMasterDataFromAPI, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchPtpMomMasterData())
        .thenAnswer((_) => throw Exception("Api Error"));

    when(() => mockDBSource.getDispositionData()).thenAnswer((_) => []);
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
    // Act
    Result<PTPMOMMasterDataOfflineEntity> result =
        await repositoryImpl.fetchPtpMomMasterData();
    // Expect
    expect((result as Fail<PTPMOMMasterDataOfflineEntity>).errorMessage,
        "Instance of 'Error'");
  });

  test("fetchConfigCollectionsDataFromAPI, success case", () async {
    List<ConfigurationsResponseList>? configCollectionsData = [
      ConfigurationsResponseList(configName: "VehicleWith", configValues: [
        "Customer",
      ]),
      ConfigurationsResponseList(configName: "ProofOfVisit", configValues: [
        "Factory photo",
      ]),
      ConfigurationsResponseList(configName: "PersonContacted", configValues: [
        "Customer Relative / Friend/ Other",
      ])
    ];

    List<ConfigurationsDataEntity> configDataEntity = [
      ConfigurationsDataEntity("VehicleWith", [
        "Customer",
      ]),
      ConfigurationsDataEntity("ProofOfVisit", [
        "Factory photo",
      ]),
      ConfigurationsDataEntity("PersonContacted", [
        "Customer Relative / Friend/ Other",
      ])
    ];
    List<ConfigurationsDataCommonEntity>? vehicleWithDataEntity = [
      ConfigurationsDataCommonEntity("Customer")
    ];
    List<ConfigurationsDataCommonEntity>? proofOfVisitDataEntity = [
      ConfigurationsDataCommonEntity("Factory photo")
    ];
    List<ConfigurationsDataCommonEntity>? personContactedDataEntity = [
      ConfigurationsDataCommonEntity("Customer Relative / Friend/ Other")
    ];

    var responseModel =
        ConfigurationsDataResp(configList: configCollectionsData);

    var responseEntity = PTPMOMConfigCollectionsDataEntity(
        configDataEntity: configDataEntity,
        vehicleWithDataEntity: vehicleWithDataEntity,
        proofOfVisitDataEntity: proofOfVisitDataEntity,
        personContactedDataEntity: personContactedDataEntity);

    var response =
        PTPMOMConfigCollectionsDataResp(status: "success", data: responseModel);
    when(() => mockApi.fetchPtpMomCollectionsData())
        .thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeConfigCollectionsData(any()))
        .thenAnswer((_) => true);

    when(() => mockDBSource.getConfigCollectionsData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMConfigCollectionsDataEntity> result =
        await repositoryImpl.fetchPtpMomConfigurationsData();
    // Expect
    verify(() => mockDBSource.storeConfigCollectionsData(any()));
    expect(result.status, Status.Success);
    expect((result as Success<PTPMOMConfigCollectionsDataEntity>).data,
        responseEntity);
  });

  test("fetchConfigCollectionsDataFromLocalDB, success case", () async {
    List<ConfigurationsDataCommonEntity>? vehicleWithDataEntity = [
      ConfigurationsDataCommonEntity("Customer")
    ];
    List<ConfigurationsDataCommonEntity>? proofOfVisitDataEntity = [
      ConfigurationsDataCommonEntity("Factory photo")
    ];
    List<ConfigurationsDataCommonEntity>? personContactedDataEntity = [
      ConfigurationsDataCommonEntity("Customer Relative / Friend/ Other")
    ];
    var responseEntity = PTPMOMConfigCollectionsDataEntity(
        vehicleWithDataEntity: vehicleWithDataEntity,
        proofOfVisitDataEntity: proofOfVisitDataEntity,
        personContactedDataEntity: personContactedDataEntity);

    List<ConfigurationsResponseListDataDB> configRespDB = [
      ConfigurationsResponseListDataDB("1", "VehicleWith", configValues: [
        "Customer",
      ]),
      ConfigurationsResponseListDataDB("2", "ProofOfVisit", configValues: [
        "Factory photo",
      ]),
      ConfigurationsResponseListDataDB("2", "PersonContacted", configValues: [
        "Customer Relative / Friend/ Other",
      ])
    ];

    List<PTPMOMConfigCollectionsDataDB> configListCollectionDB = [
      PTPMOMConfigCollectionsDataDB("1", configListData: configRespDB)
    ];

    when(() => mockDBSource.getConfigCollectionsData())
        .thenAnswer((_) => configListCollectionDB);
    // Act
    Result<PTPMOMConfigCollectionsDataEntity> result =
        await repositoryImpl.fetchPtpMomConfigurationsData();

    expect(result.status, Status.Success);
    expect((result as Success<PTPMOMConfigCollectionsDataEntity>).data,
        responseEntity);
  });

  test(
      "fetchConfigCollectionsDataFromAPI, failure => Storage Failure For ConfigCollectionDataDB",
      () async {
    List<ConfigurationsResponseList>? configCollectionsData = [
      ConfigurationsResponseList(configName: "VehicleWith", configValues: [
        "Customer",
      ]),
      ConfigurationsResponseList(configName: "ProofOfVisit", configValues: [
        "Factory photo",
      ]),
      ConfigurationsResponseList(configName: "PersonContacted", configValues: [
        "Customer Relative / Friend/ Other",
      ])
    ];
    var responseModel =
        ConfigurationsDataResp(configList: configCollectionsData);

    var response =
        PTPMOMConfigCollectionsDataResp(status: "success", data: responseModel);
    when(() => mockApi.fetchPtpMomCollectionsData())
        .thenAnswer((_) => Future.value(response));

    when(() => mockDBSource.getConfigCollectionsData()).thenAnswer((_) => []);

    when(() => mockDBSource.storeConfigCollectionsData(any()))
        .thenAnswer((_) => false);

    // Act
    Result<PTPMOMConfigCollectionsDataEntity> result =
        await repositoryImpl.fetchPtpMomConfigurationsData();
    // Expect
    verify(() => mockDBSource.storeConfigCollectionsData(any()));

    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMConfigCollectionsDataEntity>).errorMessage,
        kConfigCollectionsDataStorageFailure);
  });

  test("fetchConfigCollectionsDataFromAPI, failure => Not Sure", () async {
    var responseModel = ConfigurationsDataResp(configList: []);
    // Arrange
    var response =
        PTPMOMConfigCollectionsDataResp(status: "failure", data: responseModel);
    when(() => mockApi.fetchPtpMomCollectionsData())
        .thenAnswer((_) => Future.value(response));

    when(() => mockDBSource.getConfigCollectionsData()).thenAnswer((_) => []);

    // Act
    Result<PTPMOMConfigCollectionsDataEntity> result =
        await repositoryImpl.fetchPtpMomConfigurationsData();
    // Expect
    expect(result.status, Status.Failure);
    expect((result as Fail<PTPMOMConfigCollectionsDataEntity>).errorMessage,
        "Technical error occurred");
  });

  test("fetchConfigCollectionsDataFromAPI, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchPtpMomCollectionsData())
        .thenAnswer((_) => throw Exception("Api Error"));

    when(() => mockDBSource.getConfigCollectionsData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMConfigCollectionsDataEntity> result =
        await repositoryImpl.fetchPtpMomConfigurationsData();
    // Expect
    expect((result as Fail<PTPMOMConfigCollectionsDataEntity>).errorMessage,
        "Exception: Api Error");
  });

  test("fetchConfigCollectionsDataFromAPI, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchPtpMomCollectionsData())
        .thenAnswer((_) => throw Error());

    when(() => mockDBSource.getConfigCollectionsData()).thenAnswer((_) => []);
    // Act
    Result<PTPMOMConfigCollectionsDataEntity> result =
        await repositoryImpl.fetchPtpMomConfigurationsData();
    // Expect
    expect((result as Fail<PTPMOMConfigCollectionsDataEntity>).errorMessage,
        "Instance of 'Error'");
  });

  test("getReceiptNumbers from first launch app, success", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockApi.getReceiptNumbers())
        .thenAnswer((_) => Future.value(receiptNumberResModelSuccess));
    when(() => mockDBSource.addAllFinnOneReceiptNo(
        allReceiptNo:
            receiptNumberResModelSuccess.data?.receiptNumbers?.finnOne ??
                [])).thenAnswer((_) => Future.value(true));
    when(() => mockDBSource.addAllAutoFinReceiptNo(
        allReceiptNo:
            receiptNumberResModelSuccess.data?.receiptNumbers?.autoFin ??
                [])).thenAnswer((_) => Future.value(true));

    // Act
    Result result = await repositoryImpl.getReceiptNumbers();
    // Expect
    expect((result as Success<String>).data, "");
  });

  test("getReceiptNumbers from first launch app, no internet", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));
    // Act
    Result result = await repositoryImpl.getReceiptNumbers();
    // Expect
    expect((result as Fail<String>).errorMessage, noInternetConnection);
  });

  test("getReceiptNumbers from first launch app, failure", () async {
    // Arrange
    ReceiptNumberResponseModel response =
        ReceiptNumberResponseModel.fromJson(respMapFailure);

    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockApi.getReceiptNumbers())
        .thenAnswer((_) => Future.value(response));

    // Act
    Result result = await repositoryImpl.getReceiptNumbers();
    // Expect
    expect((result as Fail<String>).errorMessage, "Technical error occurred");
  });

  test("getReceiptNumbers from first launch app, throw exception", () async {
    // Arrange

    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockApi.getReceiptNumbers()).thenThrow((_) => Exception());

    // Act
    Result result = await repositoryImpl.getReceiptNumbers();
    // Expect
    expect((result is Fail<String>), true);
  });

  test("getReceiptNumbers for autoFin, success", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() =>
            mockApi.getReceiptNumbers(accountType: ApiParamsConstants.autoFin))
        .thenAnswer((_) => Future.value(receiptNumberResModelSuccess));
    when(() => mockDBSource.addAllFinnOneReceiptNo(
        allReceiptNo:
            receiptNumberResModelSuccess.data?.receiptNumbers?.finnOne ??
                [])).thenAnswer((_) => Future.value(true));
    when(() => mockDBSource.addAllAutoFinReceiptNo(
        allReceiptNo:
            receiptNumberResModelSuccess.data?.receiptNumbers?.autoFin ??
                [])).thenAnswer((_) => Future.value(true));

    // Act
    Result result = await repositoryImpl.getReceiptNumbers(
        accountType: ApiParamsConstants.autoFin);
    // Expect
    expect((result as Success<String>).data, "70002750401");
  });

  test("getReceiptNumbers for finnOne, success", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() =>
            mockApi.getReceiptNumbers(accountType: ApiParamsConstants.finnOne))
        .thenAnswer((_) => Future.value(receiptNumberResModelSuccess));
    when(() => mockDBSource.addAllFinnOneReceiptNo(
        allReceiptNo:
            receiptNumberResModelSuccess.data?.receiptNumbers?.finnOne ??
                [])).thenAnswer((_) => Future.value(true));
    when(() => mockDBSource.addAllAutoFinReceiptNo(
        allReceiptNo:
            receiptNumberResModelSuccess.data?.receiptNumbers?.autoFin ??
                [])).thenAnswer((_) => Future.value(true));

    // Act
    Result result = await repositoryImpl.getReceiptNumbers(
        accountType: ApiParamsConstants.finnOne);
    // Expect
    expect((result as Success<String>).data, "5550002752901");
  });

  test("getReceiptNumbers, fetch autoFin", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => [
              CollectPaymentReceiptNoDB(
                  "6550002752901",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752902",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752903",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752904",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752905",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752906",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
            ]);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() =>
            mockApi.getReceiptNumbers(accountType: ApiParamsConstants.autoFin))
        .thenAnswer(
            (_) => Future.value(receiptNumberResOnlyAutoFinModelSuccess));
    when(() => mockDBSource.addAllFinnOneReceiptNo(allReceiptNo: []))
        .thenAnswer((_) => Future.value(true));
    when(() => mockDBSource.addAllAutoFinReceiptNo(
        allReceiptNo: receiptNumberResOnlyAutoFinModelSuccess
                .data?.receiptNumbers?.autoFin ??
            [])).thenAnswer((_) => Future.value(true));

    // Act
    Result result = await repositoryImpl.getReceiptNumbers();
    // Expect
    expect((result as Success<String>).data, "");
  });

  test("getReceiptNumbers, fetch finOne", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => [
              CollectPaymentReceiptNoDB(
                  "5550002752901",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752902",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752903",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752904",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752905",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752906",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
            ]);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() =>
            mockApi.getReceiptNumbers(accountType: ApiParamsConstants.finnOne))
        .thenAnswer(
            (_) => Future.value(receiptNumberResOnlyFinOneModelSuccess));
    when(() => mockDBSource.addAllFinnOneReceiptNo(
        allReceiptNo: receiptNumberResOnlyFinOneModelSuccess
                .data?.receiptNumbers?.finnOne ??
            [])).thenAnswer((_) => Future.value(true));
    when(() => mockDBSource.addAllAutoFinReceiptNo(allReceiptNo: []))
        .thenAnswer((_) => Future.value(true));

    // Act
    Result result = await repositoryImpl.getReceiptNumbers();
    // Expect
    expect((result as Success<String>).data, "");
  });

  test("getReceiptNumbers, fetch both autoFin and finOne, Not need to call api",
      () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => [
              CollectPaymentReceiptNoDB(
                  "5550002752901",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752902",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752903",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752904",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752905",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "5550002752906",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
            ]);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => [
              CollectPaymentReceiptNoDB(
                  "6550002752901",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752902",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752903",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752904",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752905",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
              CollectPaymentReceiptNoDB(
                  "6550002752906",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
            ]);

    // Act
    Result result = await repositoryImpl.getReceiptNumbers();
    // Expect
    expect((result as Success<String>).data, "");
  });

  test("getReceiptNumbers for autoFin, Get from db", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => [
              CollectPaymentReceiptNoDB(
                  "5550002752901",
                  InboundSyncEventDBConstants.autoFin,
                  InboundSyncEventDBConstants.unassigned),
            ]);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => []);

    // Act
    Result result = await repositoryImpl.getReceiptNumbers(
        accountType: ApiParamsConstants.autoFin);
    // Expect
    expect((result as Success<String>).data, "5550002752901");
  });

  test("getReceiptNumbers for finnOne, Get from db", () async {
    // Arrange
    when(() => mockDBSource.getAllAutoFinUnassignedReceiptNo())
        .thenAnswer((_) => []);
    when(() => mockDBSource.getAllFinnOneUnassignedReceiptNo())
        .thenAnswer((_) => [
              CollectPaymentReceiptNoDB(
                  "5550002752901",
                  InboundSyncEventDBConstants.finnOne,
                  InboundSyncEventDBConstants.unassigned),
            ]);

    // Act
    Result result = await repositoryImpl.getReceiptNumbers(
        accountType: ApiParamsConstants.finnOne);
    // Expect
    expect((result as Success<String>).data, "5550002752901");
  });

  test("updateReceiptNumbersAssigned", () async {
    when(() => mockDBSource.updateReceiptNumbersAssigned(
        receiptNumber: "76543210")).thenAnswer((_) => Future.value(true));

    var result = await repositoryImpl.updateReceiptNumbersAssigned(
        receiptNumber: "76543210");

    expect(result, true);
  });
}
