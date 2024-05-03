import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/get_qr_data_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/get_qr_data_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/get_qr_data_response.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/qr_data_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockQRCodeDataApi extends Mock implements QRCodeDataApi {
  MockQRCodeDataApi(MockDio mockDio);
}

void main() {
  late QrDataRepositoryImpl qrDataRepositoryImpl;
  late MockDio mockDio;
  late MockQRCodeDataApi mockQRCodeDataApi;
  setUp(() => {
        mockDio = MockDio(),
        mockQRCodeDataApi = MockQRCodeDataApi(mockDio),
        qrDataRepositoryImpl =
            QrDataRepositoryImpl(getCodeDataApi: mockQRCodeDataApi)
      });
  group("Print Receipt QR code", () {
    test("Get encrypted value Success Status", () async {
      GetQRDataRequestModel getQRDataRequestModel = GetQRDataRequestModel(
          encryptionValue: EncryptionValue(
              headerKey: "headerKey", refNo: "refNo", refType: "refType"));
      when(() =>
              mockQRCodeDataApi.getQrData(requestBody: getQRDataRequestModel))
          .thenAnswer((_) => Future.value(GetQRDataResponseModel(
              status: "success",
              data: Data(encryptionValue: "encryptionValue"))));
      final result = await qrDataRepositoryImpl.fetchQrData(
          getQRDataRequestModel: getQRDataRequestModel);
      expect(result.status, Status.Success);
    });
    test("Get encrypted value Failure Status", () async {
      GetQRDataRequestModel getQRDataRequestModel = GetQRDataRequestModel(
          encryptionValue: EncryptionValue(
              headerKey: "headerKey", refNo: "refNo", refType: "refType"));
      when(() =>
              mockQRCodeDataApi.getQrData(requestBody: getQRDataRequestModel))
          .thenAnswer((_) => Future.value(GetQRDataResponseModel(
                errorResponse: ErrorResponse("", []),
                status: "failure",
              )));
      final result = await qrDataRepositoryImpl.fetchQrData(
          getQRDataRequestModel: getQRDataRequestModel);
      expect(result.status, Status.Failure);
    });
  });
}
