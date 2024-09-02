import "package:database/collection/data_sync/claims_config_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/api_response_db.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/claims_config_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/claims_config_data_resp.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/claims_config_master_data_respository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/claims_config_master_data_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../mock_data/claims_config_response.dart";

class MockClaimsConfigApi extends Mock implements ClaimsConfigDataApi {}

class MockClaimsConfigMasterDataDBSource extends Mock
    implements ClaimsConfigMasterDataDBSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  group("ConfigMasterDataRepositoryImpl", () {
    late ClaimsConfigMasterDataRepository claimsConfigMasterDataRepository;
    late MockClaimsConfigApi mockClaimsConfigApi;
    late MockClaimsConfigMasterDataDBSource mockClaimsConfigMasterDataDBSource;
    late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;

    setUp(() {
      mockClaimsConfigApi = MockClaimsConfigApi();
      mockClaimsConfigMasterDataDBSource = MockClaimsConfigMasterDataDBSource();
      mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
      claimsConfigMasterDataRepository = ClaimsConfigMasterDataRepositoryImpl(
        claimsConfigDataApi: mockClaimsConfigApi,
        claimsConfigMasterDataDBSource: mockClaimsConfigMasterDataDBSource,
        connectivityInfo: mockNetworkConnectivityInfo,
      );
    });
    tearDown(() {});

    test("api call fetchMasterConfigData returns  fail", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockClaimsConfigApi.fetchClaimsConfigData()).thenAnswer((_) =>
          Future.value(ClaimsConfigDataResp(status: "failure", data: [])));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));
      // Act
      final result =
          await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();

      expect(result, false);
    });
    test("fetchMasterConfigData returns true when db insert is success",
        () async {
      var responseData = ApiResponseDB(
        "",
        rawJson: "",
        syncDate: DateTimeHelper.dayOfToday(),
      );
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockClaimsConfigMasterDataDBSource.fetchClaimsConfigData())
          .thenReturn(responseData);

      // Act
      when(() => mockClaimsConfigApi.fetchClaimsConfigData())
          .thenAnswer((_) => Future.value(mockClaimsConfigModel));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));
      final result =
          await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();
      // Assert
      expect(result, true);
    });

    test("api call fetchMasterConfigData returns  success", () async {
      // Arrange
      var responseData = ApiResponseDB(
        "fetchClaimsMasterConfigData",
        rawJson: jsonStringConfig,
        syncDate: DateTime(2024, 11, 8),
      );

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockClaimsConfigMasterDataDBSource.fetchClaimsConfigData())
          .thenReturn(responseData);
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));
      when(() => mockClaimsConfigApi.fetchClaimsConfigData())
          .thenAnswer((_) => Future.value(mockClaimsConfigModel));

      // Act
      final result =
          await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();

      expect(result, true);
    });

    test("fetchMasterConfigData returns false when db insert is success",
        () async {
      // Arrange
      var responseData = ApiResponseDB(
        "fetchClaimsMasterConfigData",
        rawJson: jsonStringConfig,
        syncDate: DateTimeHelper.dayOfToday(),
      );

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));

      when(() => mockClaimsConfigMasterDataDBSource.fetchClaimsConfigData())
          .thenReturn(responseData);

      // Act
      final result =
          await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();

      // Assert
      expect(result, true);
    });
  });
}
