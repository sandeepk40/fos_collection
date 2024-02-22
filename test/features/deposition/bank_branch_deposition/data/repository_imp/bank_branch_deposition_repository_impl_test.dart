import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/error/collection_exception.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/datasource/remote/bank_branch_deposition_api.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/datasource/remote/submit_bank_branch_deposition_api.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/model/bank_branch_deposition_response_model.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/repositories/bank_branch_deposition_repository.dart";
import "package:fos_collection/features/deposition/common/data/model/bank_branch_deposition_response_model.dart";
import "package:fos_collection/features/deposition/common/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";

import "../../../../account_details/data/repository_imp/account_details_repository_impl_test.dart";
import "../../mock_data/mock_bank_branch_deposition_remote_data_source.dart";

class MockBankBranchDepositionApi extends Mock
    implements SubmitBankBranchDepositionApi {
  MockBankBranchDepositionApi(MockDio mockDio);
}


class MockDio extends Mock implements Dio {}

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late BankBranchDepositionRepository bankBranchDepositionRepositoryImpl;
  late MockBankBranchDepositionApi mockBankBranchDepositionApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockBankBranchDepositionApi = MockBankBranchDepositionApi(mockDio),
        bankBranchDepositionRepositoryImpl = BankBranchDepositionRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          bankBranchDepositionApi: mockBankBranchDepositionApi,
        )
      });

  group("Submit PIS Depositon", () {
    final requestValues = bankBranchDepositionEntity.getRequestModel().toJson()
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
}
