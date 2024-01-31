import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/datasource/remote/report_error_receipt_api.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/report_error_receipt_response_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/report_error_request_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/repository_imp/report_error_receipt_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockReportErrReceiptApi extends Mock implements ReportErrReceiptApi {
  MockReportErrReceiptApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late ReportErrReceiptRepositoryImpl reportErrReceiptRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockReportErrReceiptApi mockReportErrReceiptApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockReportErrReceiptApi = MockReportErrReceiptApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        reportErrReceiptRepositoryImpl = ReportErrReceiptRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            reportErrReceiptApi: mockReportErrReceiptApi)
      });
  ReportErrReceiptResponseModel reportErrReceiptResponseModel =
      ReportErrReceiptResponseModel(
          status: "success",
          receiptData: ReceiptData(
              receiptAmount: 1234.0,
              hpaNo: "12345",
              branch: "JNP",
              customerName: "Jethalal",
              accountType: "FINONE",
              paymentMode: "Cash",
              receiptDate: "2024-01-16T00:00:00",
              receiptNo: "12242425",
              hasError: true,
              errorReportedDate: "24 Jan 2024"));

  ReportErrReceiptResponseModel reportErrReceiptFailureResponseModel =
      ReportErrReceiptResponseModel(status: "failure", receiptData: null);

  ReportErrRequestModel reportErrRequestModel =
      ReportErrRequestModel(receiptNo: "12242425");

  group("Report Error on receipt", () {
    test("Report Error on receipt when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockReportErrReceiptApi.reportErrReceiptService(
              reportErrRequestModel: reportErrRequestModel))
          .thenAnswer(
              (_) => Future.value(reportErrReceiptFailureResponseModel));
      // act
      Result<ReceiptDataEntity> result =
          await reportErrReceiptRepositoryImpl.reportErrorReceipt("12242425");
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Report Error on receipt when API failure", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockReportErrReceiptApi.reportErrReceiptService(
              reportErrRequestModel: reportErrRequestModel))
          .thenAnswer(
              (_) => Future.value(reportErrReceiptFailureResponseModel));
      // act
      Result<ReceiptDataEntity> result =
          await reportErrReceiptRepositoryImpl.reportErrorReceipt("12242425");
      //Assert
      expect(result.status, Status.Failure);
    });
  });
}
