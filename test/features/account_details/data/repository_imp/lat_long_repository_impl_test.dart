import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/latlong/data/datasource/remote/lat_long_api.dart";
import "package:fos_collection/features/common/latlong/data/model/lat_long_response_model.dart";
import "package:fos_collection/features/common/latlong/data/repository_imp/lat_long_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockLatLongApi extends Mock implements LatLongApi {
  MockLatLongApi(MockDio mockDio);
}

void main() {
  late LatLongRepositoryImpl latLongRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockLatLongApi mockLatLongApi;

  setUp(() => {
        mockDio = MockDio(),
        mockLatLongApi = MockLatLongApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        latLongRepositoryImpl = LatLongRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            latLongApi: mockLatLongApi)
      });

  group("Fetch LatLong", () {
    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isInternetAvailable();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isInternetAvailable();
      //Assert
      expect(result, equals(false));
    });

    test("Fetch LatLong Success Status", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockLatLongApi.fetchLatLong(address: ""))
          .thenAnswer((_) => Future.value(LatLongResponseModel(
              status: "success",
              resultData: ResultData(results: [
                GeometryData(
                  geometry: Geometry(location: LocationData()),
                )
              ]))));
      final result = await latLongRepositoryImpl.fetchLatLong(address: "");
      expect(result.status, Status.Success);
    });

    test("Fetch LatLong Failure Status", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockLatLongApi.fetchLatLong(address: "")).thenAnswer((_) =>
          Future.value(LatLongResponseModel(
              errorResponse: ErrorResponse("", []),
              status: "failure",
              resultData: null)));
      final result = await latLongRepositoryImpl.fetchLatLong(address: "");
      expect(result.status, Status.Failure);
    });

    test("Fetch LatLong Failure when network false", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      final result = await latLongRepositoryImpl.fetchLatLong(address: "");
      expect(result.status, Status.Failure);
    });
  });
}
