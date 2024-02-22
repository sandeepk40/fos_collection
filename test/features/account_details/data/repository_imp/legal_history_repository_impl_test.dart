import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/legal_history_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/legal_history_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/legal_history_response_model.dart"
    as legalHistoryRes;
import "package:fos_collection/features/accounts/account_details/data/repository_imp/legal_history_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/doc_sub_type_enum_extensions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockLegalHistoryApi extends Mock implements LegalHistoryApi {
  MockLegalHistoryApi(MockDio mockDio);
}

void main() {
  late LegalHistoryRepositoryImpl legalHistoryRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockLegalHistoryApi mockLegalHistoryApi;
  String hpaNo = "1234";
  String customerEmail = "test@testmail.com";

  setUp(() => {
        mockDio = MockDio(),
        mockLegalHistoryApi = MockLegalHistoryApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        legalHistoryRepositoryImpl = LegalHistoryRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            legalHistoryApi: mockLegalHistoryApi)
      });

  group("Legal History", () {
    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //Assert
      expect(result, equals(false));
    });

    test("Legal History Success Status", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockLegalHistoryApi.getLegalHistory(
              hpaNumber: hpaNo,
              docSubType: DocSubTypes.recallNotice.subType,
              containerKey: kLegalFilesContainerKey))
          .thenAnswer((_) => Future.value(
              legalHistoryRes.LegalHistoryResponseModel(
                status: "success",
                  data: legalHistoryRes.LegalHistoryData(
                      result: legalHistoryRes.LegalHistoryResult(
                          result: [legalHistoryRes.Result()])))));
      final result = await legalHistoryRepositoryImpl.getLegalHistory(
          legalHistoryRequestModel: LegalHistoryRequestModel(
              hpaNumber: hpaNo,
              containerKey: kLegalFilesContainerKey,
              docSubType: DocSubTypes.recallNotice.subType));
      expect(result.status, Status.Success);
    });

    test("Legal History Failure Status", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockLegalHistoryApi.getLegalHistory(
              hpaNumber: hpaNo,
              docSubType: DocSubTypes.recallNotice.subType,
              containerKey: kLegalFilesContainerKey))
          .thenAnswer((_) => Future.value(legalHistoryRes.LegalHistoryResponseModel(
              errorResponse: ErrorResponse("", []), status: "failure")));
      final result = await legalHistoryRepositoryImpl.getLegalHistory(
          legalHistoryRequestModel: LegalHistoryRequestModel(
              hpaNumber: hpaNo,
              containerKey: kLegalFilesContainerKey,
              docSubType: DocSubTypes.recallNotice.subType));
      expect(result.status, Status.Failure);
    });

    test("Legal History Failure when network false", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await legalHistoryRepositoryImpl.getLegalHistory(
          legalHistoryRequestModel: LegalHistoryRequestModel(
              hpaNumber: hpaNo,
              containerKey: kLegalFilesContainerKey,
              docSubType: DocSubTypes.recallNotice.subType));
      expect(result.status, Status.Failure);
    });
  });
}
