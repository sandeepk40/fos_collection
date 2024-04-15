import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/unbatched_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/deposition_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockUnBatchedDepositionApi extends Mock
    implements UnBatchedDepositionApi {
  MockUnBatchedDepositionApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late DepositionRepositoryImpl depositionRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockUnBatchedDepositionApi mockUnBatchedDepositionApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockUnBatchedDepositionApi = MockUnBatchedDepositionApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        depositionRepositoryImpl = DepositionRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          unBatchedDepositionApi: mockUnBatchedDepositionApi,
        )
      });

  group("Get UnBatched payment list ", () {
    DepositionResponseModel getDepositionListRespModel() {
      DepositionResponseModel depositionListResponseModel =
          DepositionResponseModel(
              status: "success",
              depositionListData: DepositionListData(
                  cashOnlineList: [
                    ReceiptData(
                        receiptNo: "1004260261",
                        hpaNo: "6564049",
                        receiptAmount: 10000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Anjali Shah",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                  chequeList: [
                    ReceiptData(
                        receiptNo: "1004260263",
                        hpaNo: "6564051",
                        receiptAmount: 11000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rajnikant Gaikwad",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                  dDList: [
                    ReceiptData(
                        receiptNo: "1004260265",
                        hpaNo: "6564053",
                        receiptAmount: 25000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rohan Pulgaonkar",
                        accountType: "FINNONE",
                        branch: "JNP")
                  ],
                  totalChequeReceipts: 1,
                  totalChequeAmount: 11000,
                  totalOnlineCashAmount: 10000,
                  totalOnlineCashReceipts: 1,
                  totalDDAmount: 25000,
                  totalDDReceipts: 1));
      return depositionListResponseModel;
    }

    test("Fetch Deposition list when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUnBatchedDepositionApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => Future.value(getDepositionListRespModel()));
      // act
      Result<UnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Fetch Deposition list when Network is not connected", () async {
      DepositionResponseModel depositionListResponseModel =
          DepositionResponseModel(status: "failure", depositionListData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockUnBatchedDepositionApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => Future.value(depositionListResponseModel));
      // act
      Result<UnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Deposition list when API failure", () async {
      DepositionResponseModel depositionListResponseModel =
          DepositionResponseModel(status: "failure", depositionListData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUnBatchedDepositionApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => Future.value(depositionListResponseModel));
      // act
      Result<UnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Deposition when API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUnBatchedDepositionApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<UnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      // Expect
      expect((result as Fail<UnBatchedPaymentEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
