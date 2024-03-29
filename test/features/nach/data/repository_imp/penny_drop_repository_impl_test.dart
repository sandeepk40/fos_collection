import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/data/data_source/penny_drop_api.dart";
import "package:fos_collection/features/nach/data/model/verify_account_status_request_model.dart";
import "package:fos_collection/features/nach/data/model/verify_account_status_response_model.dart";
import "package:fos_collection/features/nach/data/repository_impl/penny_drop_repository_impl.dart";
import "package:fos_collection/features/nach/domain/entities/verify_account_status_request_entity.dart";
import "package:fos_collection/features/nach/domain/entities/verify_account_status_response_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockPennyDropApi extends Mock implements PennyDropApi {
  MockPennyDropApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockPennyDropApi mockPennyDropApi;
  late PennyDropRepositoryImpl pennyDropRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockPennyDropApi = MockPennyDropApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        pennyDropRepositoryImpl = PennyDropRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            pennyDropApi: mockPennyDropApi)
      });

  group("Verify Bank accounts Result", () {
    VerifyAccountStatusResponseModel verifyAccountStatusResponseModel =
        VerifyAccountStatusResponseModel(
            status: "success",
            data: VerifyAccountStatusDataModel(
                accountNumber: "1234567890123456",
                accountName: "Test Account",
                statusAsPerSource: "Active",
                result: true,
                score: 0.4555555));
    VerifyAccountStatusRequestEntity requestEntity =
        VerifyAccountStatusRequestEntity(
            accountNumber: "1234567890123456",
            accountHolderName: "Test Account",
            ifscCode: "HDFC000789",
            type: "Savings");

    test("Verify bank accounts when Network is connected", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPennyDropApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => Future.value(verifyAccountStatusResponseModel));
      // act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await pennyDropRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      //Assert
      expect(result.status, Status.Success);
    });
    test("Verify bank accounts when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockPennyDropApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => Future.value(verifyAccountStatusResponseModel));
      // act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await pennyDropRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Verify bank accounts Failure Status", () async {
      var expectedResponse =
          VerifyAccountStatusResponseModel(status: "failure");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPennyDropApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => Future.value(expectedResponse));
      // act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await pennyDropRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      expect(result.status, Status.Failure);
    });

    test("Verify bank accounts API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPennyDropApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await pennyDropRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      // Expect
      expect(
          (result as Fail<VerifyBankAccountStatusResponseEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
