import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/hpa_search/domain/entities/hpa_search_entity.dart";
import "package:fos_collection/features/hpa_search/domain/repositories/hpa_search_repository.dart";
import "package:fos_collection/features/hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../allocated_accounts/data/datasource/remote/local/allocated_accounts_db_datasource_test.dart";
import "../../../allocated_accounts/mock_data/mock_allocated_accounts_remote_data_source.dart";

class MockHpaSearchRepository extends Mock implements HpaSearchRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() {
    return Future.value(true);
  }
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late MockHpaSearchRepository mockHpaSearchRepository;
  late HpaSearchBloc hpaSearchBloc;
  late AllocatedAccountsRepositoryImpl accountsRepositoryImpl;
  late MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi;
  late MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
  setUp(() => {
        mockAllocatedAccountSuccessApi = MockAllocatedAccountSuccessApi(),
        mockAllocatedAccountsDbSource = MockAllocatedAccountsDbSource(),
        mockHpaSearchRepository = MockHpaSearchRepository(),
        mockAllocatedAccountsRepository = MockAllocatedAccountsRepository(),
        mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource(),
        accountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource),
        hpaSearchBloc = HpaSearchBloc(
            allocatedAccountsRepository: mockAllocatedAccountsRepository)
      });

  List<AllocatedAccountEntity> getAllocatedAccounts() {
    return [AllocatedAccountEntity(), AllocatedAccountEntity()];
  }

  group("HpaSearchBloc", () {
    test("emits HpaSearchDataState", () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(getAllocatedAccounts(), 2)),
        ),
      );
      // Act
      hpaSearchBloc.add(HpaNumberSearchEvent());
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    });

    test("emits HpaSearchDataState", () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity([], 0)),
        ),
      );
      // Act
      hpaSearchBloc.add(HpaNumberSearchEvent());
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    });

    test("Emit Error States Verify when _onApplyFilterDataUpdateEvent is added",
        () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      // Act
      hpaSearchBloc.add(HpaNumberSearchEvent());

      // Create an instance of Failure with the same message.
      final expectedStates = [
        HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.loaded),
      ];
      expectLater(hpaSearchBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
