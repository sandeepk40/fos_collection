import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/ptp_mom/data/datasource/remote/record_ptp_mom_api.dart";
import "package:fos_collection/features/ptp_mom/data/model/hpa_number_search_response_model.dart";
import "package:fos_collection/features/ptp_mom/data/model/record_ptp_mom_req_model.dart";
import "package:fos_collection/features/ptp_mom/data/model/record_ptp_mom_response_model.dart";
import "package:fos_collection/features/ptp_mom/data/repository_impl/record_ptp_mom_repository_impl.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRecordPtpMomApi extends Mock implements RecordPtpMomApi {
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

    test("searchAccountDetailsHpaNumber Success Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(status: success, accountData: AccountData())));
      Result<HpaNumberEntity> result =
      await recordPtpMomRepositoryImpl.searchAccountDetailsHpaNumber(hpaNumber: "");
      expect(result.status, Status.Success);
    });

    test("searchAccountDetailsHpaNumber Failure Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(status: failure, accountData: AccountData(),errorResponse: ErrorResponse("", [""]))));
      Result<HpaNumberEntity> result =
      await recordPtpMomRepositoryImpl.searchAccountDetailsHpaNumber(hpaNumber: "");
      expect(result.status, Status.Failure);
    });

    test("searchAccountDetailsHpaNumber Failure noInternetConnection Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(status: failure, accountData: AccountData(),errorResponse: ErrorResponse("", [""]))));
      Result<HpaNumberEntity> result =
      await recordPtpMomRepositoryImpl.searchAccountDetailsHpaNumber(hpaNumber: "");
      expect(result.status, Status.Failure);
    });


    test("RecordPtpMom Success Response", () async {
      var request = RecordPtpMomRequestModel(contactMode: "", disposition: "",hpaNo: "",actionCode: "");
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.recordPtpMom(
              recordPtpMomRequestModel: request, idempotencyId: ""))
          .thenAnswer((_) => Future.value(RecordPtpMomResponseModel(
              status: success,
              recordPtpMomResponseData: RecordPtpMomResponseData())));

      Result<RecordPtpMomResponseModel> result =
          await recordPtpMomRepositoryImpl.recordPtpMom(
              recordPtpMomRequestModel: request);
      expect(result.status, Status.Success);
    });

    //ToDo: uncomment below methods after RecordPtpMomApi.recordPtpMom failure case has been added.
    // test("RecordPtpMom Failure Response", () async {
    //   var request = RecordPtpMomRequestModel(contactMode: "", disposition: "");
    //   when(() => mockNetworkConnectivityInfo.isConnected())
    //       .thenAnswer((_) => Future.value(true));
    //   when(() => mockRecordPtpMomApi.recordPtpMom(
    //           recordPtpMomRequestModel: request))
    //       .thenAnswer(
    //           (_) => Future.value(RecordPtpMomResponseModel(status: failure, recordPtpMomResponseData: RecordPtpMomResponseData())));
    //
    //   Result<RecordPtpMomResponseModel> result =
    //       await recordPtpMomRepositoryImpl.recordPtpMom(
    //           recordPtpMomRequestModel: request);
    //   expect(result.status, Status.Failure);
    // });

    test("RecordPtpMom Failure noInternetConnection Response", () async {
      var request = RecordPtpMomRequestModel(contactMode: "", disposition: "",actionCode: "",hpaNo: "");
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));

      Result<RecordPtpMomResponseModel> result =
          await recordPtpMomRepositoryImpl.recordPtpMom(
              recordPtpMomRequestModel: request);
      expect(result.status, Status.Failure);
    });
  });
}
