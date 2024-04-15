import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/call_status_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockOnlineCallApi extends Mock implements OnlineCallApi {
  MockOnlineCallApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockOnlineCallApi mockOnlineCallApi;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;

  setUp(() => {
        mockDio = MockDio(),
        mockOnlineCallApi = MockOnlineCallApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            onlineCallApi: mockOnlineCallApi)
      });

  group("Online Call Response", () {
    OnlineCallRequestModel requestModel = OnlineCallRequestModel(
        agentNumber: "+919123456789", customerNumber: "+919187654321");

    //TODO - Gopi fix it
    // OnlineCallResponseModel responseModel = OnlineCallResponseModel(
    //     status: "success",
    //     data: Data(
    //         SuccessResponse(
    //             message: "Call successfully placed",
    //             status: "success",
    //             call_id: "501b9e18-33fc-4bbc-a92b-443bd2ca4cad")));
    OnlineCallResponseModel responseModel = OnlineCallResponseModel(
        status: "success");

    test("Network Status when connected", () async {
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
      expect(result, equals(false));
    });

    test("Online call Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockOnlineCallApi.requestOnlineCall(
              onlineCallRequestModel: requestModel))
          .thenAnswer((_) => Future.value(responseModel));

      Result<CallStatusEntity> result =
          await onlineCallRepositoryImpl.requestOnlineCall(
              agentNumber: "9123456789", customerNumber: "9187654321");

      expect(result.status, Status.Success);
    });

    test("Online call Failure Status", () async {
      var expectedResponse = OnlineCallResponseModel(
          status: "failure", data: Data());
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockOnlineCallApi.requestOnlineCall(
              onlineCallRequestModel: requestModel))
          .thenAnswer((_) => Future.value(expectedResponse));
      final result = await onlineCallRepositoryImpl.requestOnlineCall(
          agentNumber: "9123456789", customerNumber: "9187654321");
      expect(result.status, Status.Failure);
    });
  });
}
