import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/deposition/data/datasource/remote/deposition_list_api.dart";
import "package:fos_collection/features/deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/data/model/create_pay_in_slip_response_model.dart";
import "package:fos_collection/features/deposition/data/model/deposition_list_response_model.dart";
import "package:fos_collection/features/deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/domain/entities/create_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/domain/entities/deposition_unbatched_payment_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDepositionListApi extends Mock implements DepositionListApi {
  MockDepositionListApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late DepositionRepositoryImpl depositionRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDepositionListApi mockDepositionListApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockDepositionListApi = MockDepositionListApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        depositionRepositoryImpl = DepositionRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          depositionListApi: mockDepositionListApi,
        )
      });

  group("Get UnBatched payment list ", () {
    DepositionListResponseModel getDepositionListRespModel() {
      DepositionListResponseModel depositionListResponseModel =
          DepositionListResponseModel(
              status: "success",
              depositionListData: DepositionListData(
                  cashList: [
                    ReceiptData(
                        receiptNo: "1004260261",
                        hpaNo: "6564049",
                        receiptAmount: 10000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Anjali Shah",
                        branch: "JNP")
                  ],
                  chequeList: [
                    ReceiptData(
                        receiptNo: "1004260263",
                        hpaNo: "6564051",
                        receiptAmount: 11000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rajnikant Gaikwad",
                        branch: "JNP")
                  ],
                  DDList: [
                    ReceiptData(
                        receiptNo: "1004260265",
                        hpaNo: "6564053",
                        receiptAmount: 25000,
                        receiptDate: "19 Jun 2023",
                        customerName: "Rohan Pulgaonkar",
                        branch: "JNP")
                  ],
                  totalChequeReceipts: 1,
                  totalChequeAmount: 11000,
                  totalCashReceipts: 10000,
                  totalCashAmount: 1,
                  totalDDAmount: 25000,
                  totalDDReceipts: 1));
      return depositionListResponseModel;
    }

    test("Fetch Deposition list when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockDepositionListApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => Future.value(getDepositionListRespModel()));
      // act
      Result<DepositionUnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Fetch Deposition list when Network is not connected", () async {
      DepositionListResponseModel depositionListResponseModel =
          DepositionListResponseModel(
              status: "failure", depositionListData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockDepositionListApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => Future.value(depositionListResponseModel));
      // act
      Result<DepositionUnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Deposition list when API failure", () async {
      DepositionListResponseModel depositionListResponseModel =
          DepositionListResponseModel(
              status: "failure", depositionListData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockDepositionListApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => Future.value(depositionListResponseModel));
      // act
      Result<DepositionUnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch Deposition when API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockDepositionListApi.fetchUnBatchedPaymentsList())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<DepositionUnBatchedPaymentEntity> result =
          await depositionRepositoryImpl.fetchUnBatchedPayments();
      // Expect
      expect((result as Fail<DepositionUnBatchedPaymentEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
  group("Create Pay In Slip ", () {
    CreatePayInSlipResponseModel getCreatePayInSlipResponseModel() {
      CreatePayInSlipResponseModel createPayInSlipResponseModel =
          CreatePayInSlipResponseModel(
              status: "success",
              data: Data(message: "Pay-in slip generated successfully"));

      return createPayInSlipResponseModel;
    }

    DepositionUnBatchedPaymentEntity depositionUnBatchedPaymentEntity =
        DepositionUnBatchedPaymentEntity(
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
            hpaNo: e.hpaNo,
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
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockDepositionListApi.createPayInSlip(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(getCreatePayInSlipResponseModel()));
      // act
      Result<CreatePayInSlipEntity> result = await depositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Create Pay-In Slip when Network is not connected", () async {
      CreatePayInSlipResponseModel createPayInSlipResponseModel =
          CreatePayInSlipResponseModel(status: "failure", data: Data());
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockDepositionListApi.createPayInSlip(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(createPayInSlipResponseModel));
      // act
      Result<CreatePayInSlipEntity> result = await depositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Create Pay-In Slip when API failure", () async {
      CreatePayInSlipResponseModel createPayInSlipResponseModel =
          CreatePayInSlipResponseModel(status: "failure", data: Data());
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockDepositionListApi.createPayInSlip(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(createPayInSlipResponseModel));
      // act
      Result<CreatePayInSlipEntity> result = await depositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Create Pay-In Slip when API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockDepositionListApi.createPayInSlip(
              createPayInSlipRequestModel: createPayInSlipRequestModel))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<CreatePayInSlipEntity> result = await depositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel);
      // Expect
      expect((result as Fail<CreatePayInSlipEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
