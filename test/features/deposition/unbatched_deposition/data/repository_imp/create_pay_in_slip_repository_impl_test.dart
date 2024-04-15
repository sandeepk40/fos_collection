import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/create_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockCreatePayInSlipApi extends Mock implements CreatePayInSlipApi {
  MockCreatePayInSlipApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late CreatePayInSlipRepositoryImpl createPayInSlipRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockCreatePayInSlipApi mockCreatePayInSlipApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockCreatePayInSlipApi = MockCreatePayInSlipApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        createPayInSlipRepositoryImpl = CreatePayInSlipRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          createPayInSlipApi: mockCreatePayInSlipApi,
        )
      });

  group("Create Pay In Slip ", () {
    CreatePayInSlipResponseModel getCreatePayInSlipResponseModel() {
      CreatePayInSlipResponseModel createPayInSlipResponseModel =
          CreatePayInSlipResponseModel(
              status: "success",
              data: Data(message: "Pay-in slip generated successfully"));

      return createPayInSlipResponseModel;
    }

    UnBatchedPaymentEntity depositionUnBatchedPaymentEntity =
        UnBatchedPaymentEntity(
      selectedFilterType: DepositionChipFilterType.cash,
      cashListDetails: UnBatchedPaymentTypeEntity(
        paymentTypeList: [
          ReceiptDataEntity(
              receiptNo: "1004260261",
              hpaNo: "6564049",
              receiptAmount: 10000,
              receiptDate: "19 Jun 2023",
              customerName: "Anjali Shah",
              branch: "JNP")
        ],
        totalReceipts: 1,
        totalAmount: 10000,
      ),
      chequeListDetails: UnBatchedPaymentTypeEntity(
        paymentTypeList: [
          ReceiptDataEntity(
              receiptNo: "1004260264",
              hpaNo: "6564052",
              receiptAmount: 11000,
              receiptDate: "19 Jun 2023",
              customerName: "Amit Jha",
              branch: "JNP")
        ],
        totalReceipts: 1,
        totalAmount: 11000,
      ),
      dDListDetails: UnBatchedPaymentTypeEntity(
        paymentTypeList: [
          ReceiptDataEntity(
              receiptNo: "1004260265",
              hpaNo: "6564053",
              receiptAmount: 25000,
              receiptDate: "19 Jun 2023",
              customerName: "Rohan Pulgaonkar",
              branch: "JNP")
        ],
        totalReceipts: 1,
        totalAmount: 25000,
      ),
    );
    List<PaymentCollections> paymentCollectionsList = [];
    UnBatchedPaymentTypeEntity? unBatchedPaymentTypeEntity =
        depositionUnBatchedPaymentEntity
            .getUnBatchedPaymentTypeEntityByType(DepositionChipFilterType.cash);
    unBatchedPaymentTypeEntity?.paymentTypeList?.map((e) =>
        paymentCollectionsList.add(PaymentCollections(
            hpaNO: e.hpaNo,
            receiptNo: e.receiptNo ?? "",
            receiptAmount: e.receiptAmount ?? 0.0,
            branch: e.branch,
            customerName: e.customerName,
            receiptDate: e.receiptDate,
            accountType: e.accountType)));
    CreatePayInSlipRequestModel createPayInSlipRequestModel =
        CreatePayInSlipRequestModel(
            paymentMode: kCash, paymentCollections: paymentCollectionsList);
    test("Create Pay-In Slip when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCreatePayInSlipApi.createPayInSlipService(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(getCreatePayInSlipResponseModel()));
      // act
      Result<CreatePayInSlipEntity> result = await createPayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Create Pay-In Slip when Network is not connected", () async {
      CreatePayInSlipResponseModel createPayInSlipResponseModel =
          CreatePayInSlipResponseModel(status: "failure", data: Data());
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockCreatePayInSlipApi.createPayInSlipService(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(createPayInSlipResponseModel));
      // act
      Result<CreatePayInSlipEntity> result = await createPayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Create Pay-In Slip when API failure", () async {
      CreatePayInSlipResponseModel createPayInSlipResponseModel =
          CreatePayInSlipResponseModel(status: "failure", data: Data());
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCreatePayInSlipApi.createPayInSlipService(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(createPayInSlipResponseModel));
      // act
      Result<CreatePayInSlipEntity> result = await createPayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Create Pay-In Slip when API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCreatePayInSlipApi.createPayInSlipService(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<CreatePayInSlipEntity> result = await createPayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      // Expect
      expect((result as Fail<CreatePayInSlipEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
