import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/pis_details/data/datasource/remote/pis_details_api.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_request_model.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_response_model.dart";
import "package:fos_collection/features/deposition/pis_details/data/repository_imp/pis_details_repository_impl.dart";
import "package:fos_collection/features/deposition/pis_details/domain/entities/pis_details_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockPISDetailsApi extends Mock implements PISDetailsApi {
  MockPISDetailsApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late PISDetailsRepositoryImpl pisDetailsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockPISDetailsApi mockPISDetailsApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockPISDetailsApi = MockPISDetailsApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        pisDetailsRepositoryImpl = PISDetailsRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          pisDetailsApi: mockPISDetailsApi,
        )
      });

  group("Fetch Pay In Slip Details", () {
    PISDetailsResponseModel getPISDetailsRespModel() {
      PISDetailsResponseModel pisDetailsResponseModel = PISDetailsResponseModel(
        status: "success",
        pisDetailsData: PISData(
            payInSlipNo: "75628889423176129",
            status: "completed",
            paymentMode: "cash",
            pisCreationDate: "24 May 2023",
            totalAmount: 20000,
            placeOfDeposit: "Bank",
            ackSlipModel: [
              AckSlipModel(
                  acknowledgementSlip: "", acknowledgementSlipName: ""),
            ],
//            branch: "HDFC - CA - 57500000466620",
            receiptDetails: [
              ReceiptDetails(
                  receiptNo: "1004260265",
                  hpaNo: "6564053",
                  receiptAmount: 20000,
                  receiptDate: "19 Jun 2023",
                  customerName: "Rohan Pulgaonkar",
                  accountType: "FINNONE",
                  branch: "JNP"),
            ]),
      );
      return pisDetailsResponseModel;
    }

    test("Fetch Pay In Slip when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPISDetailsApi.getPISDetails(
              payInSlipNo:
                  getPISDetailsRespModel().pisDetailsData?.payInSlipNo))
          .thenAnswer((_) => Future.value(getPISDetailsRespModel()));
      // act
      Result<PISDetailsEntity> result =
          await pisDetailsRepositoryImpl.fetchPISDetails(
              pisDetailsRequestModel:
                  PISDetailsRequestModel(payInSlipNo: "75628889423176129"));
      //Assert
      expect(result.status, Status.Success);
    });

    test("Fetch Pay In Slip details list when Network is not connected",
        () async {
      PISDetailsResponseModel pisDetailsResponseModel =
          PISDetailsResponseModel(status: "failure", pisDetailsData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() =>
              mockPISDetailsApi.getPISDetails(payInSlipNo: "75628889423176129"))
          .thenAnswer((_) => Future.value(pisDetailsResponseModel));
      // act
      Result<PISDetailsEntity> result =
          await pisDetailsRepositoryImpl.fetchPISDetails(
              pisDetailsRequestModel:
                  PISDetailsRequestModel(payInSlipNo: "75628889423176129"));
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Pay In Slip details when API failure", () async {
      PISDetailsResponseModel pisDetailsResponseModel =
          PISDetailsResponseModel(status: "failure", pisDetailsData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockPISDetailsApi.getPISDetails(payInSlipNo: "75628889423176129"))
          .thenAnswer((_) => Future.value(pisDetailsResponseModel));
      // act
      Result<PISDetailsEntity> result =
          await pisDetailsRepositoryImpl.fetchPISDetails(
              pisDetailsRequestModel:
                  PISDetailsRequestModel(payInSlipNo: "75628889423176129"));
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Pay In Slip Details when API failure, failure => Api Error",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockPISDetailsApi.getPISDetails(payInSlipNo: "75628889423176129"))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<PISDetailsEntity> result =
          await pisDetailsRepositoryImpl.fetchPISDetails(
              pisDetailsRequestModel:
                  PISDetailsRequestModel(payInSlipNo: "75628889423176129"));
      // Expect
      expect((result as Fail<PISDetailsEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
