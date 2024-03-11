import "package:database/master/master_database_connector.dart";
import "package:database/master/tables/bank_master.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/data/data_source/add_bank_account_api.dart";
import "package:fos_collection/features/nach/data/model/add_bank_account_request_model.dart";
import "package:fos_collection/features/nach/data/model/add_bank_account_response_model.dart";
import "package:fos_collection/features/nach/data/repository_impl/add_bank_account_repository_impl.dart";
import "package:fos_collection/features/nach/domain/entities/add_bank_account_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockAddBankAccountApi extends Mock implements AddBankAccountApi {
  MockAddBankAccountApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockAMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {}

class FakeBankMasterDB extends Fake implements BankMasterDB {}

void main() {
  late MockAddBankAccountApi mockAddBankAccountApi;
  late AddBankAccountRepositoryImpl addBankAccountRepositoryImpl;
  late MockAMasterDatabaseConnector masterDatabaseConnector;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        registerFallbackValue(FakeBankMasterDB()),
        mockAddBankAccountApi = MockAddBankAccountApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        masterDatabaseConnector = MockAMasterDatabaseConnector(),
        addBankAccountRepositoryImpl = AddBankAccountRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            addBankAccountApi: mockAddBankAccountApi,
            masterDatabaseConnector: masterDatabaseConnector)
      });

  group("Add bank account Result", () {
    AddBankAccountResponseModel responseModel = AddBankAccountResponseModel(
        status: "success",
        data: AddBankAccountDataModel(message: "Account added successfully"));

    AddBankAccountEntity addBankAccountEntity = AddBankAccountEntity(
        bankName: "HDFC",
        accountNumber: "1234567890123456",
        accountHolderName: "Test Account",
        accountType: "Savings",
        customerType: "Borrower",
        hpaNo: "123333",
        ifscCode: "ALLA0212112");

    test("Add bank account when Network is connected", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAddBankAccountApi.addBankAccount(
              requestValues:
                  AddBankAccountRequestModel.toJson(addBankAccountEntity)))
          .thenAnswer((_) => Future.value(responseModel));
      // act
      Result result = await addBankAccountRepositoryImpl.submitAddAccount(
          addBankAccountEntity: addBankAccountEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Add bank account when Network is not connected", () async {
      AddBankAccountResponseModel responseModel =
          AddBankAccountResponseModel(status: "failure", data: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockAddBankAccountApi.addBankAccount(
              requestValues:
                  AddBankAccountRequestModel.toJson(addBankAccountEntity)))
          .thenAnswer((_) => Future.value(responseModel));
      // act
      Result result = await addBankAccountRepositoryImpl.submitAddAccount(
          addBankAccountEntity: addBankAccountEntity);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Add bank account Failure Status", () async {
      var expectedResponse = AddBankAccountResponseModel(
          status: "failure", data: AddBankAccountDataModel(message: null));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAddBankAccountApi.addBankAccount(
              requestValues:
                  AddBankAccountRequestModel.toJson(addBankAccountEntity)))
          .thenAnswer((_) => Future.value(expectedResponse));
      // act
      Result result = await addBankAccountRepositoryImpl.submitAddAccount(
          addBankAccountEntity: addBankAccountEntity);
      expect(result.status, Status.Failure);
    });

    test("Add bank account API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAddBankAccountApi
            ..addBankAccount(
                requestValues:
                    AddBankAccountRequestModel.toJson(addBankAccountEntity)))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result result = await addBankAccountRepositoryImpl.submitAddAccount(
          addBankAccountEntity: addBankAccountEntity);
      // Expect
      expect((result as Fail<dynamic>).errorMessage, "Exception: Api Error");
    });

    test("Get Bank Master data", () async {
      BankMasterDB bankMasterDB = BankMasterDB("1",
          neftCode: "UTIB0000037",
          bankName: "HDFC",
          bankBranch: "HYD",
          bankBranchCode: "0282",
          bankGroup: "");

      when(() => masterDatabaseConnector.queryBankInBankMaster(
          neftCode: "UTIB0000037")).thenAnswer((_) => bankMasterDB);
      // act
      var result = await addBankAccountRepositoryImpl
          .getBankInBankMasterDb("UTIB0000037");
      //Assert
      expect(result?.bankName, "HDFC");
    });
  });
}
