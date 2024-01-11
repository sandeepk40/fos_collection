import "package:database/master/master_database_connector.dart";
import "package:database/master/tables/bank_master.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/error/collection_exception.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/datasource/remote/bank_branch_deposition_api.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/model/bank_branch_deposition_response_model.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/repositories/bank_branch_deposition_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";

import "../../../../account_details/data/repository_imp/account_details_repository_impl_test.dart";
import "../../mock_data/mock_bank_branch_deposition_remote_data_source.dart";

class MockBankBranchDepositionApi extends Mock
    implements BankBranchDepositionApi {
  MockBankBranchDepositionApi(MockDio mockDio);
}

class MockMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {
  MockMasterDatabaseConnector(int databaseSchemaVersion);
}

class MockDio extends Mock implements Dio {}

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late BankBranchDepositionRepository bankBranchDepositionRepositoryImpl;
  late MockBankBranchDepositionApi mockBankBranchDepositionApi;
  late MockMasterDatabaseConnector mockMasterDatabaseConnector;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockBankBranchDepositionApi = MockBankBranchDepositionApi(mockDio),
        mockMasterDatabaseConnector =
            MockMasterDatabaseConnector(databaseSchemaVersion),
        bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          bankBranchDepositionApi: mockBankBranchDepositionApi,
          masterDatabaseConnector: mockMasterDatabaseConnector,
        )
      });

  group("Bank Branch Depositions", () {
    group('Search MMFSL Branch List', () {
      test("Get list of Bank & Branch when Search string matched", () {
        // Stub the `sound` method.
        when(() => mockMasterDatabaseConnector
                .queryBankBranchAndCodeListInMaster(searchString: searchString))
            .thenAnswer((_) => listBankMasterDB);
        // act
        List<BankMasterDB> result = bankBranchDepositionRepositoryImpl
            .getBankBranchAndCodeListInMasterDb(searchString);
        //Assert
        expect(result.length, greaterThan(0));
      });

      test("Get zero result of Bank & Branch when Search string not matched",
          () {
        // Stub the `sound` method.
        when(() => mockMasterDatabaseConnector
                .queryBankBranchAndCodeListInMaster(searchString: searchString))
            .thenAnswer((_) => []);
        // act
        List<BankMasterDB> result = bankBranchDepositionRepositoryImpl
            .getBankBranchAndCodeListInMasterDb(searchString);
        //Assert
        expect(result.length, equals(0));
      });

      test("Get list of Bank & Branch with throws an exception", () {
        // Stub the `sound` method.
        when(() => mockMasterDatabaseConnector
                .queryBankBranchAndCodeListInMaster(searchString: searchString))
            .thenThrow(NotFoundFailure());
        // act
        List<BankMasterDB> result = bankBranchDepositionRepositoryImpl
            .getBankBranchAndCodeListInMasterDb(searchString);
        //Assert
        expect(result.length, equals(0));
      });
    });

    group('Get User Mapped Bank List', () {
      test(
          "Get accounts mapped to the user with success response when network is available",
          () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(true));
        when(() => mockBankBranchDepositionApi.getBankListMappedToUser())
            .thenAnswer((_) => Future.value(userMappedBankResponseModel));
        // act
        Result<List<MappedBankDetailEntity>> result =
            await bankBranchDepositionRepositoryImpl.getBankListMappedToUser();

        //Assert
        expect(result.status, Status.Success);
        expect((result as Success<List<MappedBankDetailEntity>>).data.length,
            greaterThan(0));
      });

      test("Get accounts mapped to the user when network is not available",
          () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(false));
        // act
        Result<List<MappedBankDetailEntity>> result =
            await bankBranchDepositionRepositoryImpl.getBankListMappedToUser();
        //Assert
        expect(result.status, Status.Failure);
      });

      test(
          "Get accounts mapped to the user when network is available but failure in response",
          () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(true));
        when(() => mockBankBranchDepositionApi.getBankListMappedToUser())
            .thenAnswer(
                (_) => Future.value(userMappedBankFailureResponseModel));

        // act
        Result<List<MappedBankDetailEntity>> result =
            await bankBranchDepositionRepositoryImpl.getBankListMappedToUser();

        //Assert
        expect(result.status, Status.Failure);
      });

      test("Get accounts mapped to the user thows an exception", () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(true));
        when(() => mockBankBranchDepositionApi.getBankListMappedToUser())
            .thenThrow(NotFoundFailure());

        // act
        Result<List<MappedBankDetailEntity>> result =
            await bankBranchDepositionRepositoryImpl.getBankListMappedToUser();

        //Assert
        expect(mockBankBranchDepositionApi.getBankListMappedToUser,
            throwsA(isA<NotFoundFailure>()));
        expect(result.status, Status.Failure);
      });
    });

    group("Submit PIS Depositon", () {
      final requestValues = bankBranchDepositionEntity
          .getRequestModel()
          .toJson()
        ..removeWhere((key, value) => value == null);

      test("Submit PIS Deposition when network is not available", () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(false));
        // act
        Result<BankBranchDepositionResponseModel> result =
            await bankBranchDepositionRepositoryImpl
                .submitBankBranchDeposition(bankBranchDepositionEntity);
        //Assert
        expect(result.status, Status.Failure);
      });

      test(
          "Submit PIS Deposition with success response when network is available",
          () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(true));

        when(
          () => mockBankBranchDepositionApi.submitBankBranchDeposition(
            requestValues: requestValues,
          ),
        ).thenAnswer((_) => Future.value(bankBranchDepositionResponseModel));

        // act
        Result<BankBranchDepositionResponseModel> result =
            await bankBranchDepositionRepositoryImpl
                .submitBankBranchDeposition(bankBranchDepositionEntity);
        //Assert
        expect(result.status, Status.Success);
      });

      test(
          "Submit PIS Deposition with failure response when network is available",
          () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(true));
        when(() => mockBankBranchDepositionApi.submitBankBranchDeposition(
                requestValues: requestValues))
            .thenAnswer(
                (_) => Future.value(bankBranchDepositionFailureResponseModel));

        // act
        Result<BankBranchDepositionResponseModel> result =
            await bankBranchDepositionRepositoryImpl
                .submitBankBranchDeposition(bankBranchDepositionEntity);
        //Assert
        expect(result.status, Status.Failure);
      });

      test("Submit PIS Deposition with throw an exception", () async {
        // Stub the `sound` method.
        when(() => mockNetworkConnectivityInfo.isConnected())
            .thenAnswer((_) => Future.value(true));
        when(() => mockBankBranchDepositionApi.submitBankBranchDeposition(
            requestValues: requestValues)).thenThrow(NotFoundFailure());

        // act
        Result<BankBranchDepositionResponseModel> result =
            await bankBranchDepositionRepositoryImpl
                .submitBankBranchDeposition(bankBranchDepositionEntity);

        // assert
        expect(result.status, Status.Failure);
      });
    });
  });
}
