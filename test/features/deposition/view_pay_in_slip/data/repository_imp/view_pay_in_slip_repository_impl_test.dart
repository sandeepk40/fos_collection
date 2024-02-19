import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/datasource/remote/view_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/model/view_pay_in_slip_resp_model.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/repository_imp/view_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockViewPayInSlipApi extends Mock implements ViewPayInSlipApi {
  MockViewPayInSlipApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

void main() {
  late ViewPayInSlipRepositoryImpl viewPayInSlipRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockViewPayInSlipApi mockViewPayInSlipApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockViewPayInSlipApi = MockViewPayInSlipApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        viewPayInSlipRepositoryImpl = ViewPayInSlipRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          viewPayInSlipApi: mockViewPayInSlipApi,
        )
      });

  group("View Pay In Slips", () {
    ViewPayInSlipRespModel getViewPayInSlipRespModel() {
      ViewPayInSlipModel viewPayInSlipModel = ViewPayInSlipModel(
        payInSlipNo: "75628889423937490",
        status: "Created",
        totalAmount: 75000,
        pisCreationDate: "2023-04-01",
        placeOfDeposit: "Bank",
        payInSlipBankDetails: [
          PayInSlipBankDetailModel(
            branchCode: "10013197",
            branchName: "HDFC - CA - 002323223",
            tcCode: null,
          ),
          PayInSlipBankDetailModel(
            branchCode: "1600",
            branchName: "SCB-CMS-OBC-GUWAHATI",
            tcCode: null,
          ),
        ],
        reason: "Pay-in slip & bank acknowledgement slip amount mismatch",
      );
      ViewPayInSlipRespModel viewPayInSlipRespModel = ViewPayInSlipRespModel(
          status: "success",
          data: ViewPayInSlipDataResp(
            viewPayInSlips: [viewPayInSlipModel],
          ));
      return viewPayInSlipRespModel;
    }

    test("Fetch View Pay In Slips when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockViewPayInSlipApi.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(getViewPayInSlipRespModel()));
      // act
      Result<ViewPayInSlipDataEntity> result =
          await viewPayInSlipRepositoryImpl.fetchViewPayInSlips();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Fetch View Pay In Slips when Network is not connected", () async {
      ViewPayInSlipRespModel viewPayInSlipRespModel = ViewPayInSlipRespModel(
          status: "failure", data: ViewPayInSlipDataResp(viewPayInSlips: []));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockViewPayInSlipApi.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(viewPayInSlipRespModel));
      // act
      Result<ViewPayInSlipDataEntity> result =
          await viewPayInSlipRepositoryImpl.fetchViewPayInSlips();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch View Pay In Slips when API failure", () async {
      ViewPayInSlipRespModel viewPayInSlipRespModel = ViewPayInSlipRespModel(
          status: "failure", data: ViewPayInSlipDataResp(viewPayInSlips: []));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockViewPayInSlipApi.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(viewPayInSlipRespModel));
      // act
      Result<ViewPayInSlipDataEntity> result =
          await viewPayInSlipRepositoryImpl.fetchViewPayInSlips();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Fetch View Pay In Slips when API failure, failure => Api Error",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockViewPayInSlipApi.fetchViewPayInSlips())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<ViewPayInSlipDataEntity> result =
          await viewPayInSlipRepositoryImpl.fetchViewPayInSlips();
      // Expect
      expect((result as Fail<ViewPayInSlipDataEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
