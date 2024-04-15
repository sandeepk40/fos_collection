import "package:database/collection/undeposited_payments/undeposited_payments_db_source_impl.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/undeposited_payments_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/undeposited_payments_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/undeposited_payments_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockUnDepositedPaymentsApi extends Mock
    implements UnDepositedPaymentsApi {
  MockUnDepositedPaymentsApi(MockDio mockDio);
}

class MockUnDepositedPaymentsDbDataSource extends Mock
    implements UnDepositedPaymentsDbDataSource {}

class MockDio extends Mock implements Dio {}

void main() {
  late UnDepositedPaymentsRepositoryImpl unDepositedPaymentsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockUnDepositedPaymentsApi mockUnDepositedPaymentsApi;
  late MockUnDepositedPaymentsDbDataSource mockUnDepositedPaymentsDbDataSource;

  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockUnDepositedPaymentsApi = MockUnDepositedPaymentsApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockUnDepositedPaymentsDbDataSource =
            MockUnDepositedPaymentsDbDataSource(),
        unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            unDepositedPaymentsApi: mockUnDepositedPaymentsApi,
            dataSource: mockUnDepositedPaymentsDbDataSource),
      });

  group("Get UnDeposited Payment list ", () {
    UnDepositedPaymentsResponseModel getUnDepositedPaymentsResponseModel() {
      UnDepositedPaymentsResponseModel unDepositedPaymentsResponseModel =
          UnDepositedPaymentsResponseModel(
        status: "success",
        data: UnDepositedPaymentsResponseData(
          unDepositedPaymentsList: [
            UnDepositedPayment(
                hpaNo: "5410777",
                handOverStatus: "CREATED",
                batchStatus: "UNBATCHED",
                receiptDate: "2024-01-02",
                receiptAmount: 2000,
                receiptNo: "70000089151",
                paymentMode: "CASH",
                totalAmount: 10000),
            UnDepositedPayment(
                hpaNo: "5354540",
                handOverStatus: "CREATED",
                batchStatus: "UNBATCHED",
                receiptDate: "2024-01-05",
                receiptAmount: 2000,
                receiptNo: "70000089151",
                paymentMode: "DD",
                totalAmount: 20000),
          ],
        ),
      );
      return unDepositedPaymentsResponseModel;
    }

    test("Fetch UnDeposited payment list when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUnDepositedPaymentsApi.getUnDepositedPayments())
          .thenAnswer(
              (_) => Future.value(getUnDepositedPaymentsResponseModel()));
      when(() => mockUnDepositedPaymentsDbDataSource
          .saveUnDepositedPayments(any())).thenAnswer((_) => true);
      // act
      Result<List<UnDepositedPaymentsEntity>> result =
          await unDepositedPaymentsRepositoryImpl.fetchUnDepositedPayments();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Fetch UnDeposited payment list when list is null", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUnDepositedPaymentsApi.getUnDepositedPayments())
          .thenAnswer((_) => Future.value(UnDepositedPaymentsResponseModel(
              status: "success", data: UnDepositedPaymentsResponseData())));
      when(() => mockUnDepositedPaymentsDbDataSource
          .saveUnDepositedPayments(any())).thenAnswer((_) => true);
      // act
      Result<List<UnDepositedPaymentsEntity>> result =
          await unDepositedPaymentsRepositoryImpl.fetchUnDepositedPayments();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Fetch UnDeposited payment list when Network is not connected",
        () async {
      //TODO: handle for offline after done with implementation for offline
      UnDepositedPaymentsResponseModel unDepositedPaymentsResponseModel =
          UnDepositedPaymentsResponseModel(status: "failure");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockUnDepositedPaymentsApi.getUnDepositedPayments())
          .thenAnswer((_) => Future.value(unDepositedPaymentsResponseModel));
      // act
      Result<List<UnDepositedPaymentsEntity>> result =
          await unDepositedPaymentsRepositoryImpl.fetchUnDepositedPayments();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch UnDeposited payment list when API failure", () async {
      UnDepositedPaymentsResponseModel unDepositedPaymentsResponseModel =
          UnDepositedPaymentsResponseModel(status: "failure");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUnDepositedPaymentsApi.getUnDepositedPayments())
          .thenAnswer((_) => Future.value(unDepositedPaymentsResponseModel));
      // act
      Result<List<UnDepositedPaymentsEntity>> result =
          await unDepositedPaymentsRepositoryImpl.fetchUnDepositedPayments();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch UnDeposited payments when API failure, failure => Api Error",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUnDepositedPaymentsApi.getUnDepositedPayments())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<List<UnDepositedPaymentsEntity>> result =
          await unDepositedPaymentsRepositoryImpl.fetchUnDepositedPayments();
      // Expect
      expect((result as Fail<List<UnDepositedPaymentsEntity>>).errorMessage,
          "Exception: Api Error");
    });
  });
}
