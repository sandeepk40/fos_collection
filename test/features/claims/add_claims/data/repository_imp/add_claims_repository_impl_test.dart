import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/claims/add_claims/data/datasource/add_claims_api.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_request_model.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_response_model.dart";
import "package:fos_collection/features/claims/add_claims/data/repository_impl/add_claims_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockAddClaimsApi extends Mock implements AddClaimsApi {
  MockAddClaimsApi(MockDio mockDio);
}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

void main() {
  late AddClaimsRepositoryImpl addClaimsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockAddClaimsApi mockAddClaimsApi;
  late MockOutboundSyncEventDBSource mockOutboundSyncEventDBSource;

  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockAddClaimsApi = MockAddClaimsApi(mockDio),
        mockOutboundSyncEventDBSource = MockOutboundSyncEventDBSource(),
        addClaimsRepositoryImpl = AddClaimsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            dataSource: mockOutboundSyncEventDBSource,
            addClaimsApi: mockAddClaimsApi)
      });
  group("Add claims", () {
    test("Submit claims data Success Status", () async {
      SubmitClaimsRequest submitClaimsRequest = SubmitClaimsRequest(
          modeOfTravel: "modeOfTravel",
          visitPurpose: "visitPurpose",
          purpose: "purpose",
          subPurpose: "subPurpose");
      when(() =>
          mockAddClaimsApi.addClaimsDetails(
              submitClaimsRequestModel: submitClaimsRequest)).thenAnswer((_) =>
          Future.value(SubmitClaimsResponseModel(status: "success", data: "")));
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      final result = await addClaimsRepositoryImpl.addUserClaimsData(
          submitClaimsRequestModel: submitClaimsRequest);
      expect(result.status, Status.Success);
    });

    test("Submit claims data Failure Status", () async {
      SubmitClaimsRequest submitClaimsRequest = SubmitClaimsRequest(
          modeOfTravel: "modeOfTravel",
          visitPurpose: "visitPurpose",
          purpose: "purpose",
          subPurpose: "subPurpose");
      when(() => mockAddClaimsApi.addClaimsDetails(
              submitClaimsRequestModel: submitClaimsRequest))
          .thenAnswer((_) => Future.value(SubmitClaimsResponseModel(
                status: "failure",
                errorResponse: ErrorResponse("", []),
              )));
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      final result = await addClaimsRepositoryImpl.addUserClaimsData(
          submitClaimsRequestModel: submitClaimsRequest);
      expect(result.status, Status.Failure);
    });
  });
}
