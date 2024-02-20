import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/resend_receipt_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/resend_receipt_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/resend_receipt_response_model.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/resend_receipt_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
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

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late ResendReceiptRepositoryImpl resendReceiptRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockResendReceiptApi mockResendReceiptApi;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  String hpaNo = "1234";
  String customerEmail = "test@testmail.com";
  String clusterId = "adf12435";
  PaymentHistoryItemEntity itemEntity = PaymentHistoryItemEntity(
      mobileNo: "9845634567",
      paymentMode: "Cash",
      receiptNo: "1004260261",
      amount: 15000.00,
      paymentDate: "2024-01-09");

  setUp(() => {
        mockDio = MockDio(),
        mockResendReceiptApi = MockResendReceiptApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockAllocatedAccountsRepository = MockAllocatedAccountsRepository(),
        resendReceiptRepositoryImpl = ResendReceiptRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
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
      when(() => mockResendReceiptApi.resendReceipt(
          requestValues: ResendReceiptRequestMapper.toJson(
              itemEntity, hpaNo, customerEmail, clusterId))).thenAnswer(
          (_) => Future.value(ResendReceiptResponseModel(status: "success")));
      when(() => mockResendReceiptApi.resendReceipt(
          requestValues: ResendReceiptRequestMapper.toJson(
              itemEntity, hpaNo, customerEmail, clusterId))).thenAnswer(
          (_) => Future.value(ResendReceiptResponseModel(status: "success")));

      final result = await resendReceiptRepositoryImpl.resendReceipt(
          hpaNumber: hpaNo,
          paymentItemEntity: itemEntity,
          clusterId: clusterId,
          receiptEmail: customerEmail);
      expect(result.status, Status.Success);
    });

    test("Resend Receipt Failure Status", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockResendReceiptApi.resendReceipt(
          requestValues: ResendReceiptRequestMapper.toJson(
              itemEntity, hpaNo, customerEmail, clusterId))).thenAnswer((_) =>
          Future.value(ResendReceiptResponseModel(
              errorResponse: ErrorResponse("", []), status: "failure")));
      final result = await resendReceiptRepositoryImpl.resendReceipt(
          hpaNumber: hpaNo,
          clusterId: clusterId,
          paymentItemEntity: itemEntity,
          receiptEmail: customerEmail);
      expect(result.status, Status.Failure);
    });

    test("Resend Receipt Failure when network false", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await resendReceiptRepositoryImpl.resendReceipt(
          hpaNumber: hpaNo,
          paymentItemEntity: itemEntity,
          receiptEmail: customerEmail);
      expect(result.status, Status.Failure);
    });
  });
}
