import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/deposition/data/datasource/remote/deposition_list_api.dart";
import "package:fos_collection/features/deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/domain/entities/create_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/domain/entities/deposition_unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/presentation/bloc/deposition_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDepositionListApi extends Mock implements DepositionListApi {
  MockDepositionListApi(MockDio mockDio);
}

class MockDepositionRepositoryImpl extends Mock
    implements DepositionRepositoryImpl {
  MockDepositionRepositoryImpl(
    MockNetworkConnectivityInfo mockNetworkConnectivityInfo,
    MockDepositionListApi mockDepositionListApi,
  );
}

class MockDio extends Mock implements Dio {}

void main() {
  late DepositionBloc depositionBloc;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDepositionListApi mockDepositionListApi;
  late MockDio mockDio;
  late MockDepositionRepositoryImpl mockDepositionRepositoryImpl;
  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockDepositionListApi = MockDepositionListApi(mockDio),
        mockDepositionRepositoryImpl = MockDepositionRepositoryImpl(
          mockNetworkConnectivityInfo,
          mockDepositionListApi,
        ),
        depositionBloc = DepositionBloc(mockDepositionRepositoryImpl)
      });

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

  CreatePayInSlipEntity createPayInSlipEntity = CreatePayInSlipEntity(
      status: "success", message: "Pay-in slip generated successfully");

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

  group("Deposition UnBatched payment list Bloc Testing", () {
    test(
        "emits DepositionCompletedState when GetDepositionUnBatchedPaymentsEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchUnBatchedPayments())
          .thenAnswer(
              (_) => Future.value(Success(depositionUnBatchedPaymentEntity)));
      // Act
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchUnBatchedPayments());
      // Assert
      verify(() => mockDepositionRepositoryImpl.fetchUnBatchedPayments());
    });

    test(
        "emits DepositionCompletedState when GetDepositionUnBatchedPaymentsEvent is added",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchUnBatchedPayments())
          .thenAnswer(
              (_) => Future.value(Success(depositionUnBatchedPaymentEntity)));

      //assert Later
      final expectedStates = [
        DepositionInitialState(),
        DepositionCompletedState(
            depositionUnBatchedPaymentEntity: depositionUnBatchedPaymentEntity),
      ];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      // Act
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchUnBatchedPayments());
    });

    test(
        "emits DepositionFailedState when GetDepositionUnBatchedPaymentsEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchUnBatchedPayments())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));

      // Assert Later
      final expectedStates = [
        DepositionInitialState(),
        DepositionFailedState("Error"),
      ];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      // Act
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchUnBatchedPayments());
    });

    test(
        "emits DepositionCompletedState when OnTapDepositionChipFilterTypeEvent triggered with cash type",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchUnBatchedPayments())
          .thenAnswer(
              (_) => Future.value(Success(depositionUnBatchedPaymentEntity)));

      //assert Later
      final expectedStates = [
        DepositionInitialState(),
        DepositionCompletedState(
            depositionUnBatchedPaymentEntity: depositionUnBatchedPaymentEntity),
      ];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      //action
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchUnBatchedPayments());
      depositionBloc.add(OnTapDepositionChipFilterTypeEvent(
          depositionChipFilterType: DepositionChipFilterType.cash));
    });
    test(
        "emits CreatedPayInSlipCompletedSlipState when ConfirmDepositionUnBatchedPaymentsEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Success(createPayInSlipEntity)));
      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockDepositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
      // Assert
      verify(() => mockDepositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });
  });
  group("Create  Pay-In Slip Bloc Testing", () {
    test(
        "emits CreatedPayInSlipCompletedSlipState when ConfirmDepositionUnBatchedPaymentsEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Success(createPayInSlipEntity)));
      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockDepositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
      // Assert
      verify(() => mockDepositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });
    test(
        "emits CreatedPayInSlipCompletedSlipState when ConfirmDepositionUnBatchedPaymentsEvent is added",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Success(createPayInSlipEntity)));

      //assert Later
      final expectedStates = [
        DepositionInitialState(),
        CreatedPayInSlipCompletedSlipState(
            createPayInSlipEntity: createPayInSlipEntity),
      ];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockDepositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });

    test(
        "emits DepositionFailedState when ConfirmDepositionUnBatchedPaymentsEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));

      // Assert Later
      final expectedStates = [
        DepositionInitialState(),
        DepositionFailedState("Error"),
      ];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockDepositionRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });
  });
}
