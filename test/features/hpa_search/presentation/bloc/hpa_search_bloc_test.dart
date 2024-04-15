import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/hpa_search/domain/repositories/hpa_search_repository.dart";
import "package:fos_collection/features/hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../account_details/presentation/bloc/account_details_bloc_test.dart";

class MockHpaSearchRepository extends Mock implements HpaSearchRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() {
    return Future.value(true);
  }
  @override
  Future<bool> isInternetAvailable() {
    return Future.value(true);
  }
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late HpaSearchBloc hpaSearchBloc;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockUserInfoRepository mockUserInfoRepository;
  UserInfoEntity userInfo = UserInfoEntity(
    branchCode: "ABH",
  );

  setUp(() => {
        mockUserInfoRepository = MockUserInfoRepository(),
        mockAllocatedAccountsRepository = MockAllocatedAccountsRepository(),
        hpaSearchBloc = HpaSearchBloc(
            allocatedAccountsRepository: mockAllocatedAccountsRepository,
            userInfoRepository: mockUserInfoRepository),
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
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(userInfo));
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
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(userInfo));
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
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(userInfo));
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
