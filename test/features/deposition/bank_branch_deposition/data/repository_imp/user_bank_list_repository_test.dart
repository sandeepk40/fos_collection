import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/error/collection_exception.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/datasource/remote/user_bank_list_api.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/user_bank_list_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";

import "../../../../account_details/data/repository_imp/account_details_repository_impl_test.dart";
import "../../mock_data/mock_bank_branch_deposition_remote_data_source.dart";

class MockUserBankListApi extends Mock implements UserBankListApi {
  MockUserBankListApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late UserBankListRepositoryImpl userBankListRepositoryImpl;
  late MockUserBankListApi mockUserBankListApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockUserBankListApi = MockUserBankListApi(mockDio),
        userBankListRepositoryImpl = UserBankListRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          userBankListApi: mockUserBankListApi,
        )
      });

  group("Get User Mapped Bank List", () {
    test(
        "Get accounts mapped to the user with success response when network is available",
        () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUserBankListApi.getBankListMappedToUser(branchCode: "ABH"))
          .thenAnswer((_) => Future.value(userMappedBankResponseModel));
      // act
      Result<List<MappedBankDetailEntity>> result =
          await userBankListRepositoryImpl.getBankListMappedToUser(
              branchCode: "ABH");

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
          await userBankListRepositoryImpl.getBankListMappedToUser(
              branchCode: "ABH");
      //Assert
      expect(result.status, Status.Failure);
    });

    test(
        "Get accounts mapped to the user when network is available but failure in response",
        () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUserBankListApi.getBankListMappedToUser(branchCode: "ABH"))
          .thenAnswer((_) => Future.value(userMappedBankFailureResponseModel));

      // act
      Result<List<MappedBankDetailEntity>> result =
          await userBankListRepositoryImpl.getBankListMappedToUser(
              branchCode: "ABH");

      //Assert
      expect(result.status, Status.Failure);
    });

    //TODO:- Sanjay or Ashvinee need to fix
    // test("Get accounts mapped to the user thows an exception", () async {
    //   // Stub the `sound` method.
    //   when(() => mockNetworkConnectivityInfo.isConnected())
    //       .thenAnswer((_) => Future.value(true));
    //   when(() => mockUserBankListApi.getBankListMappedToUser(branchCode: "ABH"))
    //       .thenThrow(NotFoundFailure());
    //
    //   // act
    //   Result<List<MappedBankDetailEntity>> result =
    //       await userBankListRepositoryImpl.getBankListMappedToUser(
    //           branchCode: "ABH");
    //
    //   //Assert
    //   expect(mockUserBankListApi.getBankListMappedToUser(branchCode: ""),
    //       throwsA(isA<NotFoundFailure>()));
    //   expect(result.status, Status.Failure);
    // });
  });
}
