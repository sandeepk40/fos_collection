import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/data/data_source/participating_bank_list_api.dart";
import "package:fos_collection/features/nach/data/model/participating_bank_list_response_model.dart";
import "package:fos_collection/features/nach/data/repository_impl/participating_bank_list_repository_impl.dart";
import "package:fos_collection/features/nach/domain/entities/participating_banks_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockParticipatingBankListApi extends Mock
    implements ParticipatingBankListApi {
  MockParticipatingBankListApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockParticipatingBankListApi mockParticipatingBankListApi;
  late ParticipatingBankListRepositoryImpl participatingBankListRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockParticipatingBankListApi = MockParticipatingBankListApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        participatingBankListRepositoryImpl =
            ParticipatingBankListRepositoryImpl(
                networkInfo: mockNetworkConnectivityInfo,
                participatingBankListApi: mockParticipatingBankListApi)
      });

  group("Participating bank list", () {
    ParticipatingBankListResponseModel participatingBankListResponseModel =
        ParticipatingBankListResponseModel(
            status: "success", data: "testingdata");

    test("Participating bank list when Network is connected", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockParticipatingBankListApi.getParticipatingBankList())
          .thenAnswer((_) => Future.value(participatingBankListResponseModel));
      // act
      Result<ParticipatingBankListsEntity> result =
          await participatingBankListRepositoryImpl.getParticipatingBankList();
      //Assert
      expect(result.status, Status.Success);
    });
    test("Participating bank list when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockParticipatingBankListApi.getParticipatingBankList())
          .thenAnswer((_) => Future.value(participatingBankListResponseModel));
      // act
      Result<ParticipatingBankListsEntity> result =
          await participatingBankListRepositoryImpl.getParticipatingBankList();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Participating bank list Failure Status", () async {
      var expectedResponse =
          ParticipatingBankListResponseModel(status: "failure", data: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockParticipatingBankListApi.getParticipatingBankList())
          .thenAnswer((_) => Future.value(expectedResponse));
      // act
      Result<ParticipatingBankListsEntity> result =
          await participatingBankListRepositoryImpl.getParticipatingBankList();
      expect(result.status, Status.Failure);
    });

    test("Participating bank list API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockParticipatingBankListApi.getParticipatingBankList())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<ParticipatingBankListsEntity> result =
          await participatingBankListRepositoryImpl.getParticipatingBankList();
      // Expect
      expect((result as Fail<ParticipatingBankListsEntity>).errorMessage, "");
    });
  });
}
