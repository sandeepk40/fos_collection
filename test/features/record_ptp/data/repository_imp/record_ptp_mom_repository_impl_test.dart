import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/record_ptp/data/model/record_ptp_req_model.dart";
import "package:fos_collection/features/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/record_ptp/data/repository_impl/record_ptp_repository_impl.dart";
import "package:fos_collection/features/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRecordPtpMomApi extends Mock implements RecordPtpApi {
  MockRecordPtpMomApi(MockDio mockDio);
}

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {
  MockAccountDetailsApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockRecordPtpMomApi mockRecordPtpMomApi;
  late MockAccountDetailsApi mockAccountDetailsApi;
  late RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  String hpaNumber = "123";
  String success = "success";
  String failure = "failure";
  RecordPtpEntity recordPtpEntity = RecordPtpEntity();

  setUp(() => {
        mockDio = MockDio(),
        mockRecordPtpMomApi = MockRecordPtpMomApi(mockDio),
        mockAccountDetailsApi = MockAccountDetailsApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        recordPtpMomRepositoryImpl = RecordPtpMomRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            recordPtpMomApi: mockRecordPtpMomApi,
            accountDetailsApi: mockAccountDetailsApi)
      });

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

    /* test("searchAccountDetailsHpaNumber Success Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockAccountDetailsApi.fetchAccountDetails(hpaNumber: hpaNumber))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(
              status: success, accountData: AccountData())));
      Result<RecordPtpHpaSearchEntity> result = await recordPtpMomRepositoryImpl
          .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber);
      expect(result.status, Status.Success);
    });*/

    test("searchAccountDetailsHpaNumber Failure Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(
              status: failure,
              accountData: AccountData(),
              errorResponse: ErrorResponse("", [""]))));
      Result<RecordPtpHpaSearchEntity> result = await recordPtpMomRepositoryImpl
          .searchAccountDetailsHpaNumber(hpaNumber: "");
      expect(result.status, Status.Failure);
    });

    test("searchAccountDetailsHpaNumber Failure noInternetConnection Response",
        () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(
              status: failure,
              accountData: AccountData(),
              errorResponse: ErrorResponse("", [""]))));
      Result<RecordPtpHpaSearchEntity> result = await recordPtpMomRepositoryImpl
          .searchAccountDetailsHpaNumber(hpaNumber: "");
      expect(result.status, Status.Failure);
    });

    test("RecordPtpMom Success Response", () async {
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

    test("RecordPtpMom Failure noInternetConnection Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Failure);
    });
  });
}
