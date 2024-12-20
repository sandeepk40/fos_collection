import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:database/collection/data_sync/tables/record_ptp_db.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/consumed_limit_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/cutsomer_traceable_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/supervisor_visit_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/consumed_limit_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/customer_traceable_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/supervisor_visit_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/cloud_upload_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../data_sync/outbound/mock_data/mock_outbound_sync_event.dart";

class MockRecordPtpMomApi extends Mock implements RecordPtpApi {
  MockRecordPtpMomApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockFileHandler extends Mock implements FileHandler {}

class MockCloudUploadRepository extends Mock implements CloudUploadRepository {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class FakeRecordPtpDB extends Fake implements RecordPtpDB {}

class MockIsolateOutboundSyncManager extends Mock
    implements IsolateOutboundSyncManager {
  @override
  void startOutboundSyncScheduler() {}
}

void main() {
  late MockRecordPtpMomApi mockRecordPtpMomApi;
  late RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl;
  late MockOutboundSyncEventDBSource mockOutboundSyncEventDBSource;
  late MockFileHandler mockFileHandler;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockCloudUploadRepository mockCloudUploadRepository;
  late MockDio mockDio;
  RecordPtpEntity recordPtpEntity = RecordPtpEntity();

  setUpAll(() {
    registerFallbackValue(FakeRecordPtpDB());
    mockDio = MockDio();
    mockRecordPtpMomApi = MockRecordPtpMomApi(mockDio);
    mockOutboundSyncEventDBSource = MockOutboundSyncEventDBSource();
    mockFileHandler = MockFileHandler();
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockCloudUploadRepository = MockCloudUploadRepository();
    recordPtpMomRepositoryImpl = RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: mockNetworkConnectivityInfo,
      dataSource: mockOutboundSyncEventDBSource,
      fileHandler: mockFileHandler,
      recordPtpMomApi: mockRecordPtpMomApi,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    recordPtpEntity.allocatedAccountEntity =
        AllocatedAccountEntity(loanAccountNumber: "1235566");
    recordPtpEntity.selectModeOfContact = "CALL";
  });

  group("Record PTP MOM", () {
    test("Network Status when connected", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isInternetAvailable();
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isInternetAvailable();
      expect(result, equals(false));
    });

    test("RecordPtpMom Idempotent Success Response ", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCloudUploadRepository.uploadMediaToS3(recordPtpEntity))
          .thenAnswer((_) => Future.value(Result.success(null)));
      when(() => mockRecordPtpMomApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition"))
          .thenAnswer((_) => Future.value(idempotentIdSuccessResponse));

      when(() => mockRecordPtpMomApi.recordPtp(
              idempotencyId:
                  idempotentIdSuccessResponse.data.data?.idempotenetId ?? 0,
              requestValues: recordPtpEntity.toJson()))
          .thenAnswer((_) => Future.value(recordPtpSuccessResponse));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Success);
    });

    test("RecordPtpMom Idempotent Failure Response ", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCloudUploadRepository.uploadMediaToS3(recordPtpEntity))
          .thenAnswer((_) => Future.value(Result.success(null)));
      when(() => mockRecordPtpMomApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition"))
          .thenAnswer((_) => Future.value(idempotentIdFailureResponse));

      when(() => mockRecordPtpMomApi.recordPtp(
              idempotencyId:
                  idempotentIdSuccessResponse.data.data?.idempotenetId ?? 0,
              requestValues: recordPtpEntity.toJson()))
          .thenAnswer((_) => Future.value(recordPtpSuccessResponse));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Failure);
    });

    test("RecordPtpMom Failure Response", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCloudUploadRepository.uploadMediaToS3(recordPtpEntity))
          .thenAnswer((_) => Future.value(Result.success(null)));
      when(() => mockRecordPtpMomApi
              .recordPtp(idempotencyId: 0, requestValues: {}))
          .thenAnswer((_) => Future.value(recordPtpFailureResponse));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Failure);
    });

    test("RecordPtpMom Failure Response from s3 image upload", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCloudUploadRepository.uploadMediaToS3(recordPtpEntity))
          .thenAnswer(
              (_) => Future.value(Result.failure(ErrorResponse("error", []))));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Failure);
    });

    test("RecordPtpMom Success Response when user not connected to internet",
        () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockOutboundSyncEventDBSource.addPtpRecord(
              dbModel: any(named: "dbModel")))
          .thenAnswer((_) => Future.value(true));
      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Success);
    });

    // test("RecordPtpMom Failure noInternetConnection Response", () async {
    //   when(() => mockNetworkConnectivityInfo.isConnected())
    //       .thenAnswer((_) => Future.value(false));
    //
    //   Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
    //       .recordPtpMom(recordPtpEntity: recordPtpEntity);
    //   expect(result.status, Status.Success);
    // });

    test("RecordPtpMom offlineRestriction Success Response ", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      Result<dynamic> result =
          await recordPtpMomRepositoryImpl.offlineRestriction();
      expect(result.status, Status.Success);
    });

    test(
        "RecordPtpMom offlineRestriction Failure Response "
        "with error code ER001", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockOutboundSyncEventDBSource.unSyncCollectPayments())
          .thenAnswer((_) => [
                CollectPaymentDB("1"),
                CollectPaymentDB("2"),
                CollectPaymentDB("3"),
                CollectPaymentDB("4"),
                CollectPaymentDB("5"),
                CollectPaymentDB("6"),
                CollectPaymentDB("7"),
                CollectPaymentDB("8")
              ]);

      Result<dynamic> result =
          await recordPtpMomRepositoryImpl.offlineRestriction();
      expect(result.status, Status.Failure);
    });

    test(
        "RecordPtpMom offlineRestriction Failure Response "
        "with error code ER002", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockOutboundSyncEventDBSource.unSyncCollectPayments())
          .thenAnswer((_) => [
                CollectPaymentDB("1", totalTransactionAmount: 300001),
              ]);
      Result<dynamic> result =
          await recordPtpMomRepositoryImpl.offlineRestriction();
      expect(result.status, Status.Failure);
    });
  });

  test("RecordPtpMom customerTraceable Success Response ", () async {
    CustomerTraceableResponseModel responseModel =
        CustomerTraceableResponseModel(status: "success", data: "");
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    when(() => mockRecordPtpMomApi.getCustomerTraceableDetails(
        hpaNumber: "1234567",
        dispositionType: "",
        contactMode: "Call")).thenAnswer((_) => Future.value(responseModel));

    Result<CustomerTraceableEntity> result =
        await recordPtpMomRepositoryImpl.getCustomerTraceableDetails(
            hpaNumber: "1234567", dispositionType: "", contactMode: "Call");
    expect(result.status, Status.Success);
  });

  test("RecordPtpMom customerTraceable failure response ", () async {
    CustomerTraceableResponseModel responseModel =
        CustomerTraceableResponseModel(status: "failure", data: "");
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    when(() => mockRecordPtpMomApi.getCustomerTraceableDetails(
        hpaNumber: "1234567",
        dispositionType: "",
        contactMode: "Call")).thenAnswer((_) => Future.value(responseModel));

    Result<CustomerTraceableEntity> result =
        await recordPtpMomRepositoryImpl.getCustomerTraceableDetails(
            hpaNumber: "1234567", dispositionType: "", contactMode: "Call");
    expect(result.status, Status.Failure);
  });

  test("RecordPtpMom customerTraceable Network failure response ", () async {
    CustomerTraceableResponseModel responseModel =
        CustomerTraceableResponseModel(status: "failure", data: "");
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));

    when(() => mockRecordPtpMomApi.getCustomerTraceableDetails(
        hpaNumber: "1234567",
        dispositionType: "",
        contactMode: "Call")).thenAnswer((_) => Future.value(responseModel));

    Result<CustomerTraceableEntity> result =
        await recordPtpMomRepositoryImpl.getCustomerTraceableDetails(
            hpaNumber: "1234567", dispositionType: "", contactMode: "Call");
    expect(result.status, Status.Failure);
  });

  test("RecordPtpMom SupervisorDetail Success Response ", () async {
    SuperVisorVisitResponseModel responseModel =
        SuperVisorVisitResponseModel(status: "success", data: "");
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    when(() =>
            mockRecordPtpMomApi.getSuperVisorVisitDetails(hpaNumber: "1234567"))
        .thenAnswer((_) => Future.value(responseModel));

    Result<SuperVisorVisitEntity> result = await recordPtpMomRepositoryImpl
        .getSuperVisorVisitDetails(hpaNumber: "1234567");
    expect(result.status, Status.Success);
  });

  test("RecordPtpMom SupervisorDetail Success failure ", () async {
    SuperVisorVisitResponseModel responseModel =
        SuperVisorVisitResponseModel(status: "failure", data: "");
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    when(() =>
            mockRecordPtpMomApi.getSuperVisorVisitDetails(hpaNumber: "1234567"))
        .thenAnswer((_) => Future.value(responseModel));

    Result<SuperVisorVisitEntity> result = await recordPtpMomRepositoryImpl
        .getSuperVisorVisitDetails(hpaNumber: "1234567");
    expect(result.status, Status.Failure);
  });

  test("RecordPtpMom SupervisorDetail Network failure response ", () async {
    SuperVisorVisitResponseModel responseModel =
        SuperVisorVisitResponseModel(status: "failure", data: "");
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));

    when(() =>
            mockRecordPtpMomApi.getSuperVisorVisitDetails(hpaNumber: "1234567"))
        .thenAnswer((_) => Future.value(responseModel));

    Result<SuperVisorVisitEntity> result = await recordPtpMomRepositoryImpl
        .getSuperVisorVisitDetails(hpaNumber: "1234567");
    expect(result.status, Status.Failure);
  });

  test("RecordPtpMom TotalConsumedLimit Success Response ", () async {
    ConsumedLimitResponseModel responseModel = ConsumedLimitResponseModel(
        status: "success",
        data: ConsumedLimitResponseData(totalConsumedLimit: ""));
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    when(() => mockRecordPtpMomApi.getConsumedLimit(
        clusterId: "12345678",
        receiptDate: "12-mar-2024",
        amount: "")).thenAnswer((_) => Future.value(responseModel));

    Result<ConsumedLimitEntity> result =
        await recordPtpMomRepositoryImpl.getConsumedLimit(
            clusterId: "12345678", receiptDate: "12-mar-2024", amount: "");
    expect(result.status, Status.Success);
  });

  test("RecordPtpMom SupervisorDetail failure response ", () async {
    ConsumedLimitResponseModel responseModel = ConsumedLimitResponseModel(
        status: "failure",
        data: ConsumedLimitResponseData(totalConsumedLimit: ""));
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    when(() => mockRecordPtpMomApi.getConsumedLimit(
        clusterId: "12345678",
        receiptDate: "12-mar-2024",
        amount: "")).thenAnswer((_) => Future.value(responseModel));

    Result<ConsumedLimitEntity> result =
        await recordPtpMomRepositoryImpl.getConsumedLimit(
            clusterId: "12345678", receiptDate: "12-mar-2024", amount: "");
    expect(result.status, Status.Failure);
  });

  test("RecordPtpMom SupervisorDetail Network failure response ", () async {
    ConsumedLimitResponseModel responseModel = ConsumedLimitResponseModel(
        status: "failure",
        data: ConsumedLimitResponseData(totalConsumedLimit: ""));
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));

    when(() => mockRecordPtpMomApi.getConsumedLimit(
        clusterId: "12345678",
        receiptDate: "12-mar-2024",
        amount: "")).thenAnswer((_) => Future.value(responseModel));

    Result<ConsumedLimitEntity> result =
        await recordPtpMomRepositoryImpl.getConsumedLimit(
            clusterId: "12345678", receiptDate: "12-mar-2024", amount: "");
    expect(result.status, Status.Failure);
  });
}
