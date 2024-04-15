import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/datasource/remote/error_receipt_api.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/error_receipt_response_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/repository_imp/error_receipt_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockErrorReceiptApi extends Mock implements ErrorReceiptApi {
  MockErrorReceiptApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late ErrorReceiptRepositoryImpl errorReceiptRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockErrorReceiptApi mockErrorReceiptApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockErrorReceiptApi = MockErrorReceiptApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        errorReceiptRepositoryImpl = ErrorReceiptRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          errorReceiptApi: mockErrorReceiptApi,
        )
      });

  group("Get Error Receipt details", () {
    ErrorReceiptResponseModel errorReceiptResponseModel =
        ErrorReceiptResponseModel(
      status: "success",
      errorReceiptData: ErrorReceiptData(
          receiptAmount: 1234.0,
          hpaNo: "12345",
          branch: "JNP",
          customerName: "Jethalal",
          accountType: "FINONE",
          paymentMode: "Cash",
          receiptDate: "2024-01-16T00:00:00",
          receiptNo: "12242425"),
    );

    ErrorReceiptResponseModel errorReceiptFailureResponseModel =
        ErrorReceiptResponseModel(status: "failure", errorReceiptData: null);

    test("Fetch Error Receipt details when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockErrorReceiptApi.getErrorReceiptDetails())
          .thenAnswer((_) => Future.value(errorReceiptResponseModel));
      // act
      Result<ReceiptDataEntity> result =
          await errorReceiptRepositoryImpl.fetchErrorReceiptDetails();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Fetch Error Receipt details when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockErrorReceiptApi.getErrorReceiptDetails())
          .thenAnswer((_) => Future.value(errorReceiptFailureResponseModel));
      // act
      Result<ReceiptDataEntity> result =
          await errorReceiptRepositoryImpl.fetchErrorReceiptDetails();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Error Receipt details when API failure", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockErrorReceiptApi.getErrorReceiptDetails())
          .thenAnswer((_) => Future.value(errorReceiptFailureResponseModel));
      // act
      Result<ReceiptDataEntity> result =
          await errorReceiptRepositoryImpl.fetchErrorReceiptDetails();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Error Receipt details when API failure, failure => Api Error",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockErrorReceiptApi.getErrorReceiptDetails())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<ReceiptDataEntity> result =
          await errorReceiptRepositoryImpl.fetchErrorReceiptDetails();
      // Expect
      expect((result as Fail<ReceiptDataEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
