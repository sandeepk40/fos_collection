import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:database/collection/data_sync/tables/record_ptp_db.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/cloud%20_upload_repository.dart";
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
  String hpaNumber = "123";
  String success = "success";
  String failure = "failure";
  RecordPtpEntity recordPtpEntity = RecordPtpEntity();

  setUp(() {
    registerFallbackValue(FakeRecordPtpDB());
    mockDio = MockDio();
    mockRecordPtpMomApi = MockRecordPtpMomApi(mockDio);
    mockOutboundSyncEventDBSource = MockOutboundSyncEventDBSource();
    mockFileHandler = MockFileHandler();
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockCloudUploadRepository = MockCloudUploadRepository();
    recordPtpMomRepositoryImpl = RecordPtpRepositoryManagerImpl(
      networkInfo: mockNetworkConnectivityInfo,
      dataSource: mockOutboundSyncEventDBSource,
      fileHandler: mockFileHandler,
      recordPtpMomApi: mockRecordPtpMomApi,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
  });

  //TODO: Need to Fix
  group("Record PTP MOM", () {
    test("Network Status when connected", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isConnected();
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
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      Result<dynamic> result =
          await recordPtpMomRepositoryImpl.offlineRestriction();
      expect(result.status, Status.Success);
    });

    test(
        "RecordPtpMom offlineRestriction Failure Response "
        "with error code ER001", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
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
      when(() => mockNetworkConnectivityInfo.isConnected())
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
}
