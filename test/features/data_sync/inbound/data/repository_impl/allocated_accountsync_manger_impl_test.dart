import "dart:typed_data";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/account_last_sync_details_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/allocated_account_offline_entity.dart";
import "package:network/repository/models/result.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";

import "package:fos_collection/features/data_sync/inbound/domain/repository/allocated_accountsync_repository.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/allocated_accountsync_manager_impl.dart";
import "package:storage/storage.dart";
import "package:clock/clock.dart";

class MockAllocatedAccountSyncRepository extends Mock
    implements AllocatedAccountSyncRepository {}

class MockAllocatedAccountSyncDBSourceImpl extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockStorage extends Mock implements Storage {}

void main() {
  late AllocatedAccountSyncManagerImpl repositoryImpl;
  late MockAllocatedAccountSyncRepository mockAllocatedAccountSyncRepository;
  late MockStorage mockStorage;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockAllocatedAccountSyncDBSourceImpl
      mockAllocatedAccountSyncDBSourceImpl;
  setUp(() {
    mockAllocatedAccountSyncRepository = MockAllocatedAccountSyncRepository();
    mockUserInfoRepository = MockUserInfoRepository();
    mockAllocatedAccountSyncDBSourceImpl =
        MockAllocatedAccountSyncDBSourceImpl();
    mockStorage = MockStorage();
    repositoryImpl = AllocatedAccountSyncManagerImpl.setMockInstanceForTestCase(
      accountSyncRepository: mockAllocatedAccountSyncRepository,
      storage: mockStorage,
      userInfoRepository: mockUserInfoRepository,
      allocatedAccountSyncDBSource: mockAllocatedAccountSyncDBSourceImpl,
    );
  });
  var branchCode = "CODE";

  test("startAccountSync, check already in sync", () async {
    //arrange
    repositoryImpl.isStartAccountSync = true;
    //act
    //assert
    verifyNever(
        () => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate));
  });

  test("startAccountSync, can not sync, because already synced", () async {
    //arrange
    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(DateTime.now()));
    //act
    //assert
    verifyNever(() =>
        mockStorage.getItem(key: LocalStorageKey.inProgressAllocAccSyncDate));
    expect(repositoryImpl.isStartAccountSync, equals(false));
  });

  test(
      "startAccountSync, can sync, because last synced yesterday, but allocatedAccountsCounts got zero",
      () async {
    //arrange
    var lastSyncServerDateString = "2024-08-05T14:08:50";
    var lastSyncServerDate = DateTime(2024, 08, 05, 14, 08, 50);
    var lastSyncDate = DateTime(2024, 08, 05, 12, 08, 50);

    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(lastSyncDate));
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccSyncDate))
        .thenAnswer((_) => Future.value());
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
        Future.value(
            UserInfoEntity(branchCode: branchCode, empCode: "userId")));

    when(() => mockAllocatedAccountSyncRepository.fetchAccountLastSync())
        .thenAnswer((_) => Future.value(Result.success(
            AccountLastSyncDetailsEntity(
                lastSyncTime: lastSyncServerDateString))));

    when(() =>
        mockAllocatedAccountSyncRepository.fetchAllocatedAccountsForOffline(
            pageNumber: 1,
            pageSize: repositoryImpl.pageSize,
            userIds: "userId",
            lastServerSyncDateTime: lastSyncServerDate)).thenAnswer((_) =>
        Future.value(Result.success(AllocatedAccountOfflineDataEntity(
            allocatedAccountsCounts: 0, totalCount: repositoryImpl.pageSize))));

    when(() => mockAllocatedAccountSyncRepository.clearOutDatedAccountsFromDB(
        lastSyncServerDate)).thenAnswer((_) => Future.value(true));

    when(() => mockStorage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate,
        value: lastSyncServerDate)).thenAnswer((_) => Future.value());

    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate,
        value: null)).thenAnswer((_) => Future.value());

    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: null)).thenAnswer((_) => Future.value());

    when(() => mockAllocatedAccountSyncDBSourceImpl
        .getHPANumbersWithNoPaymentHistory()).thenAnswer((_) => []);

    //act
    await repositoryImpl.startAccountSync();

    //assert
    verify(() => mockAllocatedAccountSyncRepository
        .clearOutDatedAccountsFromDB(lastSyncServerDate));
  });

  test(
      "startAccountSync, can sync, because last synced yesterday, and totalCount got nil",
      () async {
    //arrange
    var lastSyncServerDateString = "2024-08-05T14:08:50";
    var lastSyncServerDate = DateTime(2024, 08, 05, 14, 08, 50);
    var lastSyncDate = DateTime(2024, 08, 05, 12, 08, 50);

    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(lastSyncDate));
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccSyncDate))
        .thenAnswer((_) => Future.value());
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
        Future.value(
            UserInfoEntity(branchCode: branchCode, empCode: "userId")));
    when(() => mockAllocatedAccountSyncRepository.fetchAccountLastSync())
        .thenAnswer((_) => Future.value(Result.success(
            AccountLastSyncDetailsEntity(
                lastSyncTime: lastSyncServerDateString))));
    when(() =>
        mockAllocatedAccountSyncRepository.fetchAllocatedAccountsForOffline(
            pageNumber: 1,
            pageSize: repositoryImpl.pageSize,
            userIds: "userId",
            lastServerSyncDateTime: lastSyncServerDate)).thenAnswer((_) =>
        Future.value(Result.success(
            AllocatedAccountOfflineDataEntity(allocatedAccountsCounts: 1))));

    when(() => mockAllocatedAccountSyncRepository.clearOutDatedAccountsFromDB(
        lastSyncServerDate)).thenAnswer((_) => Future.value(true));
    when(() => mockStorage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate,
        value: lastSyncServerDate)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate,
        value: null)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: null)).thenAnswer((_) => Future.value());

    when(() => mockAllocatedAccountSyncDBSourceImpl
        .getHPANumbersWithNoPaymentHistory()).thenAnswer((_) => []);

    //act
    await repositoryImpl.startAccountSync();
    //assert
    verify(() => mockAllocatedAccountSyncRepository
        .clearOutDatedAccountsFromDB(lastSyncServerDate));
  });

  test(
      "startAccountSync, can sync, because last synced yesterday, pagination api",
      () async {
    //arrange
    var lastSyncServerDateString = "2024-08-05T14:08:50";
    var lastSyncServerDate = DateTime(2024, 08, 05, 14, 08, 50);
    var lastSyncDate = DateTime(2024, 08, 05, 12, 08, 50);

    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(lastSyncDate));
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccSyncDate))
        .thenAnswer((_) => Future.value());
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccCurrentPageNumber))
        .thenAnswer((_) => Future.value());
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
        Future.value(
            UserInfoEntity(branchCode: branchCode, empCode: "userId")));
    when(() => mockAllocatedAccountSyncRepository.fetchAccountLastSync())
        .thenAnswer((_) => Future.value(Result.success(
            AccountLastSyncDetailsEntity(
                lastSyncTime: lastSyncServerDateString))));
    when(() =>
        mockAllocatedAccountSyncRepository.fetchAllocatedAccountsForOffline(
            pageNumber: 1,
            pageSize: repositoryImpl.pageSize,
            userIds: "userId",
            lastServerSyncDateTime: lastSyncServerDate)).thenAnswer((_) =>
        Future.value(Result.success(AllocatedAccountOfflineDataEntity(
            allocatedAccountsCounts: 50, totalCount: 100))));

    when(() =>
        mockAllocatedAccountSyncRepository.fetchAllocatedAccountsForOffline(
            pageNumber: 2,
            pageSize: repositoryImpl.pageSize,
            userIds: "userId",
            lastServerSyncDateTime: lastSyncServerDate)).thenAnswer((_) =>
        Future.value(Result.success(AllocatedAccountOfflineDataEntity(
            allocatedAccountsCounts: 50, totalCount: 100))));

    when(() => mockAllocatedAccountSyncRepository.clearOutDatedAccountsFromDB(
        lastSyncServerDate)).thenAnswer((_) => Future.value(true));

    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate,
        value: lastSyncServerDate)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: 2)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: 3)).thenAnswer((_) => Future.value());

    when(() => mockStorage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate,
        value: lastSyncServerDate)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate,
        value: null)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: null)).thenAnswer((_) => Future.value());

    when(() => mockAllocatedAccountSyncDBSourceImpl
        .getHPANumbersWithNoPaymentHistory()).thenAnswer((_) => []);

    //act
    await repositoryImpl.startAccountSync();
    //assert
    verify(() => mockAllocatedAccountSyncRepository
        .clearOutDatedAccountsFromDB(lastSyncServerDate));
  });

  test(
      "startAccountSync, can sync, because last synced yesterday, today is half synced",
      () async {
    //arrange
    var lastSyncServerDateString = "2024-08-05T14:08:50";
    var lastSyncServerDate = DateTime(2024, 08, 05, 14, 08, 50);
    var lastSyncDate = DateTime(2024, 08, 05, 12, 08, 50);

    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(lastSyncDate));
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccSyncDate))
        .thenAnswer((_) => Future.value(lastSyncServerDate));
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccCurrentPageNumber))
        .thenAnswer((_) => Future.value(2));
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
        Future.value(
            UserInfoEntity(branchCode: branchCode, empCode: "userId")));
    when(() => mockAllocatedAccountSyncRepository.fetchAccountLastSync())
        .thenAnswer((_) => Future.value(Result.success(
            AccountLastSyncDetailsEntity(
                lastSyncTime: lastSyncServerDateString))));
    when(() =>
        mockAllocatedAccountSyncRepository.fetchAllocatedAccountsForOffline(
            pageNumber: 2,
            pageSize: repositoryImpl.pageSize,
            userIds: "userId",
            lastServerSyncDateTime: lastSyncServerDate)).thenAnswer((_) =>
        Future.value(Result.success(AllocatedAccountOfflineDataEntity(
            allocatedAccountsCounts: 50, totalCount: 100))));

    when(() => mockAllocatedAccountSyncRepository.clearOutDatedAccountsFromDB(
        lastSyncServerDate)).thenAnswer((_) => Future.value(true));

    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate,
        value: lastSyncServerDate)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: 3)).thenAnswer((_) => Future.value());

    when(() => mockStorage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate,
        value: lastSyncServerDate)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate,
        value: null)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
        value: null)).thenAnswer((_) => Future.value());

    when(() => mockAllocatedAccountSyncDBSourceImpl
        .getHPANumbersWithNoPaymentHistory()).thenAnswer((_) => []);

    //act
    await repositoryImpl.startAccountSync();
    //assert
    verify(() => mockAllocatedAccountSyncRepository
        .clearOutDatedAccountsFromDB(lastSyncServerDate));
  });

  test(
      "startAccountSync, can sync, because last synced yesterday, and api got failed",
      () async {
    //arrange
    var lastSyncDate = DateTime.now().subtract(const Duration(days: 1));
    var currentDate = DateTime.now();
    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(lastSyncDate));
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccSyncDate))
        .thenAnswer((_) => Future.value());
    when(() => mockAllocatedAccountSyncRepository.fetchAccountLastSync())
        .thenAnswer((_) => Future.value(Result.success(
            AccountLastSyncDetailsEntity(
                lastSyncTime: "2024-08-05T14:08:50"))));
    when(() =>
            mockAllocatedAccountSyncRepository.fetchAllocatedAccountsForOffline(
                pageNumber: 1,
                pageSize: repositoryImpl.pageSize,
                userIds: "userId",
                lastServerSyncDateTime: DateTime(2024, 08, 05, 14, 08, 50)))
        .thenAnswer((_) => Future.value(Result.apiFailure("Bad Request")));
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer((_) =>
        Future.value(
            UserInfoEntity(branchCode: branchCode, empCode: "userId")));
    when(() => mockAllocatedAccountSyncDBSourceImpl
        .getHPANumbersWithNoPaymentHistory()).thenAnswer((_) => []);

    //act
    await withClock(
      Clock.fixed(currentDate),
      () async => repositoryImpl.startAccountSync(),
    );
    //assert
    expect(repositoryImpl.isStartAccountSync, equals(false));
  });

  test("fetchHPANumbersAndUserInfo, success", () async {
    //arrange
    var hpaNumbers = ["987654321"];
    var lastSyncServerDateString = "2024-08-05T14:08:50";
    var lastSyncDate = DateTime(2024, 08, 05, 14, 08, 50);
    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(lastSyncDate));

    when(() => mockAllocatedAccountSyncRepository.fetchAccountLastSync())
        .thenAnswer((_) => Future.value(Result.success(
            AccountLastSyncDetailsEntity(
                lastSyncTime: lastSyncServerDateString))));
    when(() => mockAllocatedAccountSyncDBSourceImpl
        .getHPANumbersWithNoPaymentHistory()).thenAnswer((_) => hpaNumbers);
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
        (_) => Future.value(UserInfoEntity(branchCode: branchCode)));
    when(() => mockAllocatedAccountSyncRepository.fetchPaymentHistory(
            hpaNumbers, branchCode))
        .thenAnswer((_) => Future.value(Result.success(null)));

    //act
    await repositoryImpl.startAccountSync();
    //assert
    expect(repositoryImpl.isStartAccountSync, equals(true));
  });
}
