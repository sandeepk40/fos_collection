import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/call_status_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockCallStatusApi extends Mock implements CallStatusApi {
  MockCallStatusApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockCallStatusApi mockCallStatusApi;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;

  setUp(() => {
        mockDio = MockDio(),
        mockCallStatusApi = MockCallStatusApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        callStatusRepositoryImpl = CallStatusRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            callStatusInfoApi: mockCallStatusApi)
      });

  group("Status Api", () {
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

    test("getCallStatus - success case", () async {
      // Arrange
      final mockResponse = CallStatusResponseModel(
        status: "success",
        data: CallStatusDetailsResponseModel(
          message: "Knowlarity info",
          status: "STARTED",
          callId: "29918d9b-dc13-4db1-902c-e752d3b663c2",
        ),
      );
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCallStatusApi.getCallStatus(
              callerId: "29918d9b-dc13-4db1-902c-e752d3b663c2"))
          .thenAnswer((_) => Future.value(mockResponse));
      // Act
      Result<CallStatusEntity> result = await callStatusRepositoryImpl
          .getCallStatus(callerId: "29918d9b-dc13-4db1-902c-e752d3b663c2");
      //Assert
      expect(result.status, Status.Success);
    });

    test("getCallStatus - failure case", () async {
      // Arrange
      final mockFailureResponse = CallStatusResponseModel(
        status: "failure",
        errorResponse: ErrorResponse("500", ["Internal Server Error"]),
      );
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCallStatusApi.getCallStatus(
              callerId: "29918d9b-dc13-4db1-902c-e752d3b663c2"))
          .thenAnswer((_) => Future.value(mockFailureResponse));
      // Act
      Result<CallStatusEntity> result = await callStatusRepositoryImpl
          .getCallStatus(callerId: "29918d9b-dc13-4db1-902c-e752d3b663c2");
      //Assert
      expect(result.status, Status.Failure);
    });
  });
}
