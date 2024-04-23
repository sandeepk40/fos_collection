import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/collection_summary/data/datasource/remote/refresh_collection_summary_api.dart";
import "package:fos_collection/features/common/collection_summary/data/model/refresh_collection_summary_response_model.dart";
import "package:fos_collection/features/common/collection_summary/data/repo_impl/collection_summary_repo_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRefreshCollectionSummaryApi extends Mock
    implements RefreshCollectionSummaryApi {
  MockRefreshCollectionSummaryApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockRefreshCollectionSummaryApi mockApi;
  late CollectionSummaryRepoImpl repository;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockApi = MockRefreshCollectionSummaryApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        repository = CollectionSummaryRepoImpl(
            networkInfo: mockNetworkConnectivityInfo, apiProvider: mockApi)
      });

  group("Collection Summary Result", () {
    RefreshCollectionsSummaryResponseModel responseModel =
        RefreshCollectionsSummaryResponseModel(
      status: "success",
    );

    test("Collection Summary Refresh Api when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.refreshActivityDetails())
          .thenAnswer((_) => Future.value(responseModel));
      // act
      Result<bool> result = await repository.refreshTeamsData();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Collection Summary Refresh Api when Network is not connected",
        () async {
      RefreshCollectionsSummaryResponseModel responseModel =
          RefreshCollectionsSummaryResponseModel(status: "failure");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockApi.refreshActivityDetails())
          .thenAnswer((_) => Future.value(responseModel));
      // act
      Result<bool> result = await repository.refreshTeamsData();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Collection Summary Refresh Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.refreshActivityDetails())
          .thenAnswer((_) => Future.value(responseModel));

      Result<bool> result = await repository.refreshTeamsData();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Collection Summary Refresh Failure Status", () async {
      var expectedResponse = RefreshCollectionsSummaryResponseModel(
        status: "failure",
      );
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.refreshActivityDetails())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result = await repository.refreshTeamsData();
      expect(result.status, Status.Failure);
    });
    test("Collection Summary Refresh API failure, failure => Api Error",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.refreshActivityDetails())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<bool> result = await repository.refreshTeamsData();
      // Expect
      expect((result as Fail<bool>).errorMessage, "Exception: Api Error");
    });
  });
}
