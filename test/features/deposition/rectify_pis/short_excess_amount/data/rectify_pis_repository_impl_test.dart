import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_response_model.dart";

import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/datasource/remote/rectify_pis_api.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/model/rectify_pis_request_model.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/model/rectify_pis_response_model.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/repository_imp/rectify_pis_repository_impl.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/domain/enitities/rectify_pis_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/deposition_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockRectifyPisApi extends Mock implements RectifyPisApi {
  MockRectifyPisApi(MockDio mockDio);
}

RectifyPisResponseModel rectifyPisResponseModel() {
  return RectifyPisResponseModel(
    status: "success",
    rectifyPisData: RectifyPisData(
      pisDetails: [
        PISData(
          payInSlipNo: "F-100005825010624105607",
          reason: "excess amount submitted",
          reasonType: "EXCESS_AMOUNT_SUBMITTED",
          paymentMode: "CASH",
          status: "REJECTED",
          totalAmount: 10000,
          placeOfDeposit: "",
          pisCreationDate: "",
          ackSlipModel: [
            AckSlipModel(
                ackIndex: "",
                acknowledgementSlipName: "",
                acknowledgementSlip: "")
          ],
          branchCode: "",
          branchName: "",
          isCashCollectedOffline: false,
          receiptDetails: [
            ReceiptDetails(
                status: "",
                accountType: "",
                receiptNo: "",
                receiptAmount: 10000,
                receiptDate: "",
                customerName: "",
                branch: "",
                hpaNo: ""),
          ],
          tcCode: "",
        ),
      ],
      unbatchedPayments: UnbatchedDepositionData(
        totalDDReceipts: 0,
        totalDDAmount: 0.0,
        dDList: [],
        totalChequeAmount: 1000,
        totalChequeReceipts: 1,
        chequeList: [],
        totalOnlineCashReceipts: 1,
        totalOfflineCashReceipts: 0,
        cashOfflineList: [],
        cashOnlineList: [],
        totalOfflineCashAmount: 0,
        totalOnlineCashAmount: 1000,
      ),
    ),
  );
}

class MockDio extends Mock implements Dio {}

void main() {
  late RectifyPisRepositoryImpl rectifyPisRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockRectifyPisApi mockRectifyPisApi;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockRectifyPisApi = MockRectifyPisApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        rectifyPisRepositoryImpl = RectifyPisRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          rectifyPisApi: mockRectifyPisApi,
        )
      });

  group("Rectify Pay In Slip ", () {
    RectifyPisRequestModel rectifyPisRequestModel = RectifyPisRequestModel(
        pisNo: "F-100005825010624105607",
        accountType: "FINNONE",
        paymentMode: "CASH",
        reasonType: "EXCESS_AMOUNT_SUBMITTED",
        reason: "excess amount submitted");

    test("Rectify Pay-In Slip when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockRectifyPisApi.getRectifiedPisDetails(
              accountType: rectifyPisRequestModel.accountType,
              paymentMode: rectifyPisRequestModel.paymentMode,
              reasonType: rectifyPisRequestModel.reasonType,
              reason: rectifyPisRequestModel.reason,
              pisNo: rectifyPisRequestModel.pisNo))
          .thenAnswer((_) => Future.value(rectifyPisResponseModel()));
      // act
      Result<RectifyPisEntity> result =
          await rectifyPisRepositoryImpl.fetchRectifiedPisDetails(
              rectifyPisRequestModel: rectifyPisRequestModel);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Rectify Pay-In Slip when Network is not connected", () async {
      RectifyPisResponseModel rectifyPisResponseModel =
          RectifyPisResponseModel(status: "failure", rectifyPisData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockRectifyPisApi.getRectifiedPisDetails(
              accountType: rectifyPisRequestModel.accountType,
              paymentMode: rectifyPisRequestModel.paymentMode,
              reasonType: rectifyPisRequestModel.reasonType,
              reason: rectifyPisRequestModel.reason,
              pisNo: rectifyPisRequestModel.pisNo))
          .thenAnswer((_) => Future.value(rectifyPisResponseModel));
      // act
      Result<RectifyPisEntity> result =
          await rectifyPisRepositoryImpl.fetchRectifiedPisDetails(
              rectifyPisRequestModel: rectifyPisRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Rectify Pay-In Slip when API failure", () async {
      RectifyPisResponseModel rectifyPisResponseModel =
          RectifyPisResponseModel(status: "failure", rectifyPisData: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockRectifyPisApi.getRectifiedPisDetails(
              accountType: rectifyPisRequestModel.accountType,
              paymentMode: rectifyPisRequestModel.paymentMode,
              reasonType: rectifyPisRequestModel.reasonType,
              reason: rectifyPisRequestModel.reason,
              pisNo: rectifyPisRequestModel.pisNo))
          .thenAnswer((_) => Future.value(rectifyPisResponseModel));
      // act
      Result<RectifyPisEntity> result =
          await rectifyPisRepositoryImpl.fetchRectifiedPisDetails(
              rectifyPisRequestModel: rectifyPisRequestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Rectify Pay-In Slip when API failure, failure => Api Error",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRectifyPisApi.getRectifiedPisDetails(
              accountType: rectifyPisRequestModel.accountType,
              paymentMode: rectifyPisRequestModel.paymentMode,
              reasonType: rectifyPisRequestModel.reasonType,
              reason: rectifyPisRequestModel.reason,
              pisNo: rectifyPisRequestModel.pisNo))
          .thenAnswer((_) => throw "Technical error occurred");

      // Act
      Result<RectifyPisEntity> result =
          await rectifyPisRepositoryImpl.fetchRectifiedPisDetails(
              rectifyPisRequestModel: rectifyPisRequestModel);
      // Expect
      expect((result as Fail<RectifyPisEntity>).errorMessage,
          "Technical error occurred");
    });
  });
}
