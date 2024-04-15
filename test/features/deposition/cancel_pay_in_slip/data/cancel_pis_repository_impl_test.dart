import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/datasource/remote/cancel_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/model/cancel_pis_request_model.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/model/cancel_pis_response_model.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/repositories_impl/cancel_pis_repository_impl.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/domain/entities/cancel_pis_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockCancelPISApi extends Mock implements CancelPISApi {
  MockCancelPISApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late CancelPISRepositoryImpl cancelPISRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockCancelPISApi mockCancelPISApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockCancelPISApi = MockCancelPISApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        cancelPISRepositoryImpl = CancelPISRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          cancelPISApi: mockCancelPISApi,
        )
      });

  group("Cancel Pay In Slip ", () {
    CancelPayInSlipResponseModel cancelPayInSlipResponseModel() {
      CancelPayInSlipResponseModel cancelPayInSlipResponseModel =
          CancelPayInSlipResponseModel(
              status: "success", data: "Pay-in slip generated successfully");

      return cancelPayInSlipResponseModel;
    }

    CancelPayInSlipRequestModel cancelPayInSlipRequestModel =
        CancelPayInSlipRequestModel(pisNumbers: ["123456", "123654"]);
    test("Cancel Pay-In Slip when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCancelPISApi.cancelPayInSlipService(
              cancelPayInSlipRequestModel: cancelPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(cancelPayInSlipResponseModel()));
      // act
      Result<CancelPISEntity> result =
          await cancelPISRepositoryImpl.cancelPis(cancelPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Cancel Pay-In Slip when Network is not connected", () async {
      CancelPayInSlipResponseModel cancelPayInSlipResponseModel =
          CancelPayInSlipResponseModel(status: "failure", data: "");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockCancelPISApi.cancelPayInSlipService(
              cancelPayInSlipRequestModel: cancelPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(cancelPayInSlipResponseModel));
      // act
      Result<CancelPISEntity> result =
          await cancelPISRepositoryImpl.cancelPis(cancelPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Cancel Pay-In Slip when API failure", () async {
      CancelPayInSlipResponseModel cancelPayInSlipResponseModel =
          CancelPayInSlipResponseModel(status: "failure", data: "");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCancelPISApi.cancelPayInSlipService(
              cancelPayInSlipRequestModel: cancelPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(cancelPayInSlipResponseModel));
      // act
      Result<CancelPISEntity> result =
          await cancelPISRepositoryImpl.cancelPis(cancelPayInSlipRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Cancel Pay-In Slip when API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockCancelPISApi.cancelPayInSlipService(
              cancelPayInSlipRequestModel: cancelPayInSlipRequestModel))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<CancelPISEntity> result =
          await cancelPISRepositoryImpl.cancelPis(cancelPayInSlipRequestModel);
      // Expect
      expect((result as Fail<CancelPISEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
