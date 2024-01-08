import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/resend_receipt_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/resend_receipt_response_model.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/resend_receipt_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockResendReceiptApi extends Mock implements ResendReceiptApi {
  MockResendReceiptApi(MockDio mockDio);
}

void main() {
  late ResendReceiptRepositoryImpl resendReceiptRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockResendReceiptApi mockResendReceiptApi;
  String hpaNo = "1234";

  setUp(() => {
        mockDio = MockDio(),
        mockResendReceiptApi = MockResendReceiptApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        resendReceiptRepositoryImpl = ResendReceiptRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            resendReceiptApi: mockResendReceiptApi)
      });

  group("Resend Receipt", () {
    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //Assert
      expect(result, equals(false));
    });

    test("Resend Receipt Success Status", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockResendReceiptApi.resendReceipt(requestValues: {}))
          .thenAnswer((_) =>
              Future.value(ResendReceiptResponseModel(status: "succcess")));
      final result = await resendReceiptRepositoryImpl.resendReceipt();
      expect(result.status, Status.Success);
    });

    test("Resend Receipt Failure Status", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockResendReceiptApi.resendReceipt(requestValues: {}))
          .thenAnswer((_) => Future.value(ResendReceiptResponseModel(
              errorResponse: ErrorResponse("", []), status: "failure")));
      final result = await resendReceiptRepositoryImpl.resendReceipt();
      expect(result.status, Status.Failure);
    });
  });
}
