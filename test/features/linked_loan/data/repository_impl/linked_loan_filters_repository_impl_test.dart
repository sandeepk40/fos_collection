import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/filter/domain/category_entity.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_filter_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/repository_imp/linked_loan_filter_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockLinkedLoanFilterApi extends Mock implements LinkedLoanFilterApi {
  MockLinkedLoanFilterApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockLinkedLoanFilterApi mockLinkedLoanFilterApi;
  late LinkedLoanFilterRepositoryImpl linkedLoanFilterRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUpAll(() => {
        mockDio = MockDio(),
        mockLinkedLoanFilterApi = MockLinkedLoanFilterApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        linkedLoanFilterRepositoryImpl = LinkedLoanFilterRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            linkedLoanFilterApi: mockLinkedLoanFilterApi)
      });

  group("LinkedLoan Filter Result", () {

    test("Linked Loan Filter API when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      //TODO: After API Impl Use Below Code
      /*when(() => mockLinkedLoanFilterApi.fetchLinkedLoansFilterData())
          .thenAnswer((_) => Future.value(responseModel));*/
      // act
      Result<List<CategoryEntity>> result =
      await linkedLoanFilterRepositoryImpl.fetchLinkedLoansFilterData();
      //Assert
      expect(result.status, Status.Success);
    });

    test("Linked Loan Filter API when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      //TODO: After API Impl Use Below Code
      /*when(() => mockLinkedLoanFilterApi.fetchLinkedLoansFilterData())
          .thenAnswer((_) => Future.value(responseModel));*/
      // act
      Result<List<CategoryEntity>> result =
      await linkedLoanFilterRepositoryImpl.fetchLinkedLoansFilterData();
      //Assert
      expect(result.status, Status.Failure);
    });

  });
}
