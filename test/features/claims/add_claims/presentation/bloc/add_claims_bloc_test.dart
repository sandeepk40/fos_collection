import "package:database/collection/data_sync/claims_config_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/api_response_db.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/claims/add_claims/domain/repositories/add_claims_repository.dart";
import "package:fos_collection/features/claims/add_claims/presentation/bloc/add_claims_bloc.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/claims_config_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/claims_config_master_data_respository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/claims_config_master_data_repository.dart";
import "package:fos_collection/features/hpa_search/domain/entities/hpa_search_entity.dart";
import "package:fos_collection/features/hpa_search/domain/repositories/hpa_search_repository.dart";
import "package:fos_collection/features/hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../data_sync/inbound/mock_data/claims_config_response.dart";

class MockAddClaimsRepository extends Mock implements AddClaimsRepository {}

class MockClaimsConfigApi extends Mock implements ClaimsConfigDataApi {}

class MockClaimsConfigMasterDataDBSource extends Mock
    implements ClaimsConfigMasterDataDBSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  late MockAddClaimsRepository mockAddClaimsRepository;
  late AddClaimsBloc addClaimsBloc;
  late MockClaimsConfigApi mockClaimsConfigApi;
  late MockClaimsConfigMasterDataDBSource mockClaimsConfigMasterDataDBSource;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late ClaimsConfigMasterDataRepository claimsConfigMasterDataRepository;

  setUp(() => {
        mockAddClaimsRepository = MockAddClaimsRepository(),
        mockClaimsConfigApi = MockClaimsConfigApi(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockClaimsConfigMasterDataDBSource =
            MockClaimsConfigMasterDataDBSource(),
        claimsConfigMasterDataRepository = ClaimsConfigMasterDataRepositoryImpl(
          claimsConfigDataApi: mockClaimsConfigApi,
          claimsConfigMasterDataDBSource: mockClaimsConfigMasterDataDBSource,
          connectivityInfo: mockNetworkConnectivityInfo,
        ),
        mockClaimsConfigMasterDataDBSource =
            MockClaimsConfigMasterDataDBSource(),
        addClaimsBloc = AddClaimsBloc(
            addClaimsRepository: mockAddClaimsRepository,
            claimsConfigMasterDataRepository:
                ClaimsConfigMasterDataRepositoryImpl(
              claimsConfigDataApi: mockClaimsConfigApi,
              claimsConfigMasterDataDBSource:
                  mockClaimsConfigMasterDataDBSource,
              connectivityInfo: mockNetworkConnectivityInfo,
            ))
      });

  group("AddClaims Bloc", () {
    test("emit initial add claims page", () async {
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
          .thenAnswer((_) => Future.value(mockClaimsConfgModel));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));
      // final result =
      //     await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();

      addClaimsBloc.add(InitAddClaimsPageEvent());

      final expectedStates = [
        AddClaimsPageState(status: AddClaimsStateStatus.loading),
        AddClaimsPageState(status: AddClaimsStateStatus.closePopup),
        AddClaimsPageState(
            status: AddClaimsStateStatus.success,
            modeOfTravelList: [],
            visitPurposeList: [],
            claimsPurpoeSubpurposeList: [])
      ];
      // expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
