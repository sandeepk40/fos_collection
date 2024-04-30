import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/data/data_source/ach_mandate_api.dart";
import "package:fos_collection/features/nach/data/model/ach_mandate_request_model.dart";
import "package:fos_collection/features/nach/data/model/emandate_response_model.dart";
import "package:fos_collection/features/nach/data/repository_impl/ach_mandate_repository_impl.dart";
import "package:fos_collection/features/nach/domain/entities/emandate_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockAchMandateApi extends Mock implements AchMandateApi {
  MockAchMandateApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockAchMandateApi mockAchMandateApi;
  late AchMandateRepositoryImpl achMandateRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockAchMandateApi = MockAchMandateApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        achMandateRepositoryImpl = AchMandateRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            achMandateApi: mockAchMandateApi)
      });

  EMandateResponseModel eMandateResponseModel =
      EMandateResponseModel(status: "success", data: "Success");

  test("ACH EMandate when Network is not connected", () async {
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));
    when(() => mockAchMandateApi.getEMandateResult(
            requestValues: ACHMandateRequestModel.toJson(
                mobileNumber: "9619803979",
                loanAccountNumber: "",
                requestType: "",
                bankAccountNumber: "")))
        .thenAnswer((_) => Future.value(eMandateResponseModel));
    // act
    Result<EMandateEntity> result = await achMandateRepositoryImpl
        .getEMandateStatus("9619803979", "", "", "");
    //Assert
    expect(result.status, Status.Failure);
  });

  test("Get bank accounts Failure Status", () async {
    var expectedResponse = EMandateResponseModel(status: "failure");
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAchMandateApi.getEMandateResult(
            requestValues: ACHMandateRequestModel.toJson(
                mobileNumber: "9619803979",
                loanAccountNumber: "",
                requestType: "",
                bankAccountNumber: "")))
        .thenAnswer((_) => Future.value(expectedResponse));
    // act
    Result<EMandateEntity> result = await achMandateRepositoryImpl
        .getEMandateStatus("9619803979", "", "", "");
    expect(result.status, Status.Failure);
  });

  test("Get bank accounts API failure, failure => Api Error", () async {
    // Arrange
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAchMandateApi.getEMandateResult(
            requestValues: ACHMandateRequestModel.toJson(
                mobileNumber: "9619803979",
                loanAccountNumber: "",
                requestType: "",
                bankAccountNumber: "")))
        .thenAnswer((_) => throw Exception("Api Error"));
    // act
    Result<EMandateEntity> result = await achMandateRepositoryImpl
        .getEMandateStatus("9619803979", "", "", "");
    // Expect
    expect(
        (result as Fail<EMandateEntity>).errorMessage, "Exception: Api Error");
  });
}
