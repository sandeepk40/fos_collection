import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/file_handler.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/data_sync/outbound/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/collect_payment_db.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";

import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRecordPtpMomApi extends Mock implements RecordPtpApi {
  MockRecordPtpMomApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockFileHandler extends Mock implements FileHandler {}

void main() {
  late MockRecordPtpMomApi mockRecordPtpMomApi;
  late RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl;
  late MockOutboundSyncEventDBSource mockOutboundSyncEventDBSource;
  late MockFileHandler mockFileHandler;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  String hpaNumber = "123";
  String success = "success";
  String failure = "failure";
  RecordPtpEntity recordPtpEntity = RecordPtpEntity();

  setUp(() => {
        mockDio = MockDio(),
        mockRecordPtpMomApi = MockRecordPtpMomApi(mockDio),
        mockOutboundSyncEventDBSource = MockOutboundSyncEventDBSource(),
        mockFileHandler = MockFileHandler(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        recordPtpMomRepositoryImpl = RecordPtpMomRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            dataSource: mockOutboundSyncEventDBSource,
            fileHandler: mockFileHandler,
            recordPtpMomApi: mockRecordPtpMomApi)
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
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockRecordPtpMomApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition"))
          .thenAnswer((_) => Future.value(RecordPtpIdempotentIdResponseModel(
              status: success,
              data: RecordPtpIdempotentIdResponseData(idempotenetId: 0))));

      when(() => mockRecordPtpMomApi.recordPtp(
              idempotencyId: 0, requestValues: recordPtpEntity.toJson()))
          .thenAnswer((_) => Future.value(RecordPtpResponseModel(
              status: success, recordPtpMomResponseData: null)));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Success);
    });

    test("RecordPtpMom Failure Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi
              .recordPtp(idempotencyId: 0, requestValues: {}))
          .thenAnswer((_) => Future.value(RecordPtpResponseModel(
              status: failure,
              recordPtpMomResponseData: RecordPtpMomResponseData())));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Failure);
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
