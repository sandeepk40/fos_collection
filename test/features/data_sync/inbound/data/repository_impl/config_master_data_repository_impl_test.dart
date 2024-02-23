import "package:database/collection/data_sync/config_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/api_response_db.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/config_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/config_response_model.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/config_master_data_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../mock_data/config_response.dart";

class MockConfigApi extends Mock implements ConfigApi {}

class MockConfigMasterDataDBSource extends Mock
    implements ConfigMasterDataDBSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  group("ConfigMasterDataRepositoryImpl", () {
    late ConfigMasterDataRepository configMasterDataRepository;
    late MockConfigApi mockConfigApi;
    late MockConfigMasterDataDBSource mockConfigMasterDataDBSource;
    late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;

    setUp(() {
      mockConfigApi = MockConfigApi();
      mockConfigMasterDataDBSource = MockConfigMasterDataDBSource();
      mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
      configMasterDataRepository = ConfigMasterDataRepositoryImpl(
        configApi: mockConfigApi,
        configMasterDataDBSource: mockConfigMasterDataDBSource,
        connectivityInfo: mockNetworkConnectivityInfo,
      );
    });
    tearDown(() {});

    test("fetchMasterConfigData returns true when db insert is success",
        () async {
      // Arrange
      var responseData = ApiResponseDB(
        "fetchMasterConfigData",
        rawJson: jsonString,
        syncDate: DateTimeHelper.dayOfToday(),
      );

      when(() => mockConfigMasterDataDBSource.fetchConfigData())
          .thenReturn(responseData);

      // Act
      final result = await configMasterDataRepository.fetchMasterConfigData();

      // Assert
      expect(result, true);
    });

    test("fetchMasterConfigData returns false when db insert is success",
        () async {
      // Arrange
      var responseData = ApiResponseDB(
        "fetchMasterConfigData",
        rawJson: jsonString,
        syncDate: DateTimeHelper.dayOfToday(),
      );

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));

      when(() => mockConfigMasterDataDBSource.fetchConfigData())
          .thenReturn(responseData);

      // Act
      final result = await configMasterDataRepository.fetchMasterConfigData();

      // Assert
      expect(result, true);
    });

    test("api call fetchMasterConfigData returns  success", () async {
      // Arrange
      var responseData = ApiResponseDB(
        "fetchMasterConfigData",
        rawJson: jsonString,
        syncDate: DateTime(2024, 11, 8),
      );

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockConfigMasterDataDBSource.fetchConfigData())
          .thenReturn(responseData);
      when(() => mockConfigMasterDataDBSource.updateConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));
      when(() => mockConfigApi.fetchConfigData())
          .thenAnswer((_) => Future.value(successResponse));

      // Act
      final result = await configMasterDataRepository.fetchMasterConfigData();

      //Assert
      verify(() => mockConfigMasterDataDBSource.updateConfigData(
          jsonString: any(named: "jsonString"),
          syncDate: any(named: "syncDate")));
      expect(result, true);
    });

    test("api call fetchMasterConfigData returns  fail", () async {
      // Arrange
      var responseData = ApiResponseDB(
        "fetchMasterConfigData",
        rawJson: jsonString,
        syncDate: DateTime(2024, 11, 8),
      );
      var failureResponse = ConfigResponseModel(status: "failure", data: []);

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockConfigMasterDataDBSource.fetchConfigData())
          .thenReturn(responseData);

      when(() => mockConfigApi.fetchConfigData())
          .thenAnswer((_) => Future.value(failureResponse));

      // Act
      final result = await configMasterDataRepository.fetchMasterConfigData();

      //Assert

      expect(result, false);
    });
  });
}
