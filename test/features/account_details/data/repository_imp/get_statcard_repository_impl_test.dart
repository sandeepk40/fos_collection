import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/get_statcard_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/get_statcard_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/get_statcard_response_model.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/get_statcard_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockGetStatCardApi extends Mock implements GetStatCardApi {
  MockGetStatCardApi(MockDio mockDio);
}

void main() {
  late GetStatCardRepositoryImpl getStatCardRepositoryImpl;
  late MockDio mockDio;
  late MockGetStatCardApi mockGetStatCardApi;
  String hpaNo = "1234";

  setUp(() => {
        mockDio = MockDio(),
        mockGetStatCardApi = MockGetStatCardApi(mockDio),
        getStatCardRepositoryImpl =
            GetStatCardRepositoryImpl(getStatCardApi: mockGetStatCardApi)
      });

  group("Legal History", () {
    test("Get Stat Card Success Status", () async {
      when(() => mockGetStatCardApi.fetchStatCardPDF(
                hpaNumber: hpaNo,
              ))
          .thenAnswer((_) => Future.value(
              GetStatCardResponseModel(status: "success", statCardData: "[]")));
      final result = await getStatCardRepositoryImpl.getStatCardPDF(
          getStatCardRequestModel: GetStatCardRequestModel(
        hpaNumber: hpaNo,
      ));
      expect(result.status, Status.Success);
    });

    test("Get Stat Card Failure Status", () async {
      when(() => mockGetStatCardApi.fetchStatCardPDF(
            hpaNumber: hpaNo,
          )).thenAnswer((_) => Future.value(GetStatCardResponseModel(
            errorResponse: ErrorResponse("", []),
            status: "failure",
            statCardData: "[]",
          )));
      final result = await getStatCardRepositoryImpl.getStatCardPDF(
          getStatCardRequestModel: GetStatCardRequestModel(
        hpaNumber: hpaNo,
      ));
      expect(result.status, Status.Failure);
    });
  });
}
