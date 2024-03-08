import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/data/data_source/get_bank_accounts_api.dart";
import "package:fos_collection/features/nach/data/model/get_bank_accounts_response_model.dart";
import "package:fos_collection/features/nach/data/model/verify_account_status_request_model.dart";
import "package:fos_collection/features/nach/data/model/verify_account_status_response_model.dart";
import "package:fos_collection/features/nach/data/repository_impl/bank_accounts_repository_impl.dart";
import "package:fos_collection/features/nach/domain/entities/select_bank_account_entity.dart";
import "package:fos_collection/features/nach/domain/entities/verify_account_status_request_entity.dart";
import "package:fos_collection/features/nach/domain/entities/verify_account_status_response_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockGetBankAccountsApi extends Mock implements GetBankAccountsApi {
  MockGetBankAccountsApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockGetBankAccountsApi mockGetBankAccountsApi;
  late BankDetailsRepositoryImpl bankDetailsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockGetBankAccountsApi = MockGetBankAccountsApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        bankDetailsRepositoryImpl = BankDetailsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            getBankAccountsApi: mockGetBankAccountsApi)
      });

  group("Get Bank accounts Result", () {
    String hpaNumber = "123345";
    List<GetBankAccountsData> bankAccountsData = [
      GetBankAccountsData(
          status: "Active",
          bankName: "HDFC",
          ifscCode: "HDFC000789",
          customerType: "Borrower",
          accountType: "Savings",
          accountHolderName: "Test Account",
          accountNumber: "1234567890123456",
          isNameMatched: true,
          isRegistered: true)
    ];
    GetBankAccountsResponseModel getBankAccountsResponseModel =
        GetBankAccountsResponseModel(
            status: "success",
            data: GetBankAccountsDataModel(bankAccounts: bankAccountsData));

    test("Get bank accounts when Network is connected", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockGetBankAccountsApi.getBankAccounts(hpaNo: hpaNumber))
          .thenAnswer((_) => Future.value(getBankAccountsResponseModel));
      // act
      Result<SelectBankAccountListEntity> result =
          await bankDetailsRepositoryImpl.fetchBankAccountsData(hpaNumber);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Get bank accounts when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockGetBankAccountsApi.getBankAccounts(hpaNo: hpaNumber))
          .thenAnswer((_) => Future.value(getBankAccountsResponseModel));
      // act
      Result<SelectBankAccountListEntity> result =
          await bankDetailsRepositoryImpl.fetchBankAccountsData(hpaNumber);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Get bank accounts Failure Status", () async {
      var expectedResponse = GetBankAccountsResponseModel(
          status: "failure", data: GetBankAccountsDataModel(bankAccounts: []));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockGetBankAccountsApi.getBankAccounts(hpaNo: hpaNumber))
          .thenAnswer((_) => Future.value(expectedResponse));
      // act
      Result<SelectBankAccountListEntity> result =
          await bankDetailsRepositoryImpl.fetchBankAccountsData(hpaNumber);
      expect(result.status, Status.Failure);
    });

    test("Get bank accounts API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockGetBankAccountsApi.getBankAccounts(hpaNo: hpaNumber))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<SelectBankAccountListEntity> result =
          await bankDetailsRepositoryImpl.fetchBankAccountsData(hpaNumber);
      // Expect
      expect((result as Fail<SelectBankAccountListEntity>).errorMessage,
          "Exception: Api Error");
    });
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
      when(() => mockGetBankAccountsApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => Future.value(verifyAccountStatusResponseModel));
      // act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await bankDetailsRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      //Assert
      expect(result.status, Status.Success);
    });
    test("Verify bank accounts when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockGetBankAccountsApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => Future.value(verifyAccountStatusResponseModel));
      // act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await bankDetailsRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Verify bank accounts Failure Status", () async {
      var expectedResponse =
          VerifyAccountStatusResponseModel(status: "failure", data: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockGetBankAccountsApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => Future.value(expectedResponse));
      // act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await bankDetailsRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      expect(result.status, Status.Failure);
    });

    test("Verify bank accounts API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockGetBankAccountsApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity)))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<VerifyBankAccountStatusResponseEntity> result =
          await bankDetailsRepositoryImpl.verifyBankAccountStatus(
              requestEntity: requestEntity);
      // Expect
      expect(
          (result as Fail<VerifyBankAccountStatusResponseEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
