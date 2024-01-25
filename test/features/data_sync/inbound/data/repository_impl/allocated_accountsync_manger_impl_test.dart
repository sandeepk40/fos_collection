import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:network/repository/models/result.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";

import 'package:fos_collection/features/data_sync/inbound/domain/repository/allocated_accountsync_repository.dart';
import 'package:fos_collection/features/data_sync/inbound/data/repository_impl/allocated_accountsync_manager_impl.dart';
import "package:storage/storage.dart";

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
    repositoryImpl = AllocatedAccountSyncManagerImpl(
      accountSyncRepository: mockAllocatedAccountSyncRepository,
      storage: mockStorage,
      userInfoRepository: mockUserInfoRepository,
      allocatedAccountSyncDBSource: mockAllocatedAccountSyncDBSourceImpl,
    );
  });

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

  // NOTE:Fix It
  // test("startAccountSync, can sync, because last synced yesterday", () async {
  //   //arrange
  //   var yesterdayDate = DateTime.now().subtract(const Duration(days: 1));
  //   var currentDate = dayOfToday();
  //   when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
  //       .thenAnswer((_) => Future.value(yesterdayDate));
  //   when(() => mockStorage.getItem(
  //           key: LocalStorageKey.inProgressAllocAccSyncDate))
  //       .thenAnswer((_) => Future.value(null));
  //   when(() => mockAllocatedAccountSyncRepository
  //           .fetchAllocatedAccountsForOffline(yesterdayDate, 0, repositoryImpl.pageSize))
  //       .thenAnswer((_) => Future.value(
  //           Result.success(AllocatedAccountOfflineDataEntity([], repositoryImpl.pageSize))));
  //   when(() => mockAllocatedAccountSyncRepository
  //       .clearOutDatedAccountsFromDB(currentDate)).thenAnswer((_) => true);
  //
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.lastAllocAccSyncDate,
  //       value: currentDate)).thenAnswer((_) => Future.value(null));
  //
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccSyncDate,
  //       value: null)).thenAnswer((_) => Future.value(null));
  //
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
  //       value: null)).thenAnswer((_) => Future.value(null));
  //
  //   //act
  //   //assert
  //   verify(() => mockAllocatedAccountSyncRepository
  //       .clearOutDatedAccountsFromDB(currentDate));
  // });

  // NOTE:Fix It
  // test("startAccountSync, can sync, because last synced yesterday, and totalCount got nil", () async {
  //   //arrange
  //   var allocatedAccountOfflineEntity1 = AllocatedAccountOfflineEntity(
  //       firstName: "",
  //       lastName: "",
  //       loanAccountNumber: "",
  //       amount: 0.0,
  //       riskRating: null,
  //       dDate: null,
  //       accountStatus: null);
  //   var yesterdayDate = DateTime.now().subtract(const Duration(days: 1));
  //   var currentDate = dayOfToday();
  //
  //   when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
  //       .thenAnswer((_) => Future.value(yesterdayDate));
  //   when(() => mockStorage.getItem(
  //       key: LocalStorageKey.inProgressAllocAccSyncDate))
  //       .thenAnswer((_) => Future.value(null));
  //
  //   when(() => mockAllocatedAccountSyncRepository
  //       .fetchAllocatedAccountsForOffline(yesterdayDate, 0, repositoryImpl.pageSize))
  //       .thenAnswer((_) => Future.value(
  //       Result.success(AllocatedAccountOfflineDataEntity([allocatedAccountOfflineEntity1], null))));
  //
  //   when(() => mockAllocatedAccountSyncRepository
  //       .clearOutDatedAccountsFromDB(currentDate)).thenAnswer((_) => true);
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.lastAllocAccSyncDate,
  //       value: currentDate)).thenAnswer((_) => Future.value(null));
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccSyncDate,
  //       value: null)).thenAnswer((_) => Future.value(null));
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
  //       value: null)).thenAnswer((_) => Future.value(null));
  //
  //   //act
  //   //assert
  //   verify(() => mockAllocatedAccountSyncRepository
  //       .clearOutDatedAccountsFromDB(currentDate));
  // });

  // NOTE:Fix It
  // test(
  //     "startAccountSync, can sync, because last synced yesterday, pagination api",
  //         () async {
  //       //arrange
  //       var allocatedAccountOfflineEntity1 = AllocatedAccountOfflineEntity(
  //           firstName: "",
  //           lastName: "",
  //           loanAccountNumber: "",
  //           amount: 0.0,
  //           riskRating: null,
  //           dDate: null,
  //           accountStatus: null);
  //       var yesterdayDate = DateTime.now().subtract(const Duration(days: 1));
  //       var currentDate = dayOfToday();
  //       when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
  //           .thenAnswer((_) => Future.value(yesterdayDate));
  //       when(() => mockStorage.getItem(
  //           key: LocalStorageKey.inProgressAllocAccSyncDate))
  //           .thenAnswer((_) => Future.value(null));
  //       when(() => mockStorage.getItem(
  //           key: LocalStorageKey.inProgressAllocAccCurrentPageNumber))
  //           .thenAnswer((_) => Future.value(null));
  //
  //       when(() => mockAllocatedAccountSyncRepository
  //           .fetchAllocatedAccountsForOffline(yesterdayDate, 0, repositoryImpl.pageSize))
  //           .thenAnswer((_) => Future.value(Result.success(
  //           AllocatedAccountOfflineDataEntity(
  //               [allocatedAccountOfflineEntity1], 100))));
  //
  //       when(() => mockAllocatedAccountSyncRepository
  //           .fetchAllocatedAccountsForOffline(yesterdayDate, repositoryImpl.pageSize, repositoryImpl.pageSize))
  //           .thenAnswer((_) => Future.value(Result.success(
  //           AllocatedAccountOfflineDataEntity(
  //               [allocatedAccountOfflineEntity1], 100))));
  //
  //       when(() => mockAllocatedAccountSyncRepository
  //           .clearOutDatedAccountsFromDB(currentDate)).thenAnswer((_) => true);
  //
  //       when(() => mockStorage.setItem(
  //           key: LocalStorageKey.inProgressAllocAccSyncDate,
  //           value: currentDate)).thenAnswer((_) => Future.value(null));
  //       when(() => mockStorage.setItem(
  //           key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
  //           value: repositoryImpl.pageSize)).thenAnswer((_) => Future.value(null));
  //       when(() => mockStorage.setItem(
  //           key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
  //           value: repositoryImpl.pageSize + repositoryImpl.pageSize)).thenAnswer((_) => Future.value(null));
  //
  //       when(() => mockStorage.setItem(
  //           key: LocalStorageKey.lastAllocAccSyncDate,
  //           value: currentDate)).thenAnswer((_) => Future.value(null));
  //       when(() => mockStorage.setItem(
  //           key: LocalStorageKey.inProgressAllocAccSyncDate,
  //           value: null)).thenAnswer((_) => Future.value(null));
  //       when(() => mockStorage.setItem(
  //           key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
  //           value: null)).thenAnswer((_) => Future.value(null));
  //
  //       //act
  //       //assert
  //       verify(() => mockAllocatedAccountSyncRepository
  //           .clearOutDatedAccountsFromDB(currentDate));
  //     });

  // NOTE:Fix It
  // test(
  //     "startAccountSync, can sync, because last synced yesterday, today is half synced",
  //     () async {
  //   //arrange
  //   var allocatedAccountOfflineEntity1 = AllocatedAccountOfflineEntity(
  //       firstName: "",
  //       lastName: "",
  //       loanAccountNumber: "",
  //       amount: 0.0,
  //       riskRating: null,
  //       dDate: null,
  //       accountStatus: null);
  //   var yesterdayDate = DateTime.now().subtract(const Duration(days: 1));
  //   var currentDate = dayOfToday();
  //   when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
  //       .thenAnswer((_) => Future.value(yesterdayDate));
  //   when(() => mockStorage.getItem(
  //           key: LocalStorageKey.inProgressAllocAccSyncDate))
  //       .thenAnswer((_) => Future.value(currentDate));
  //   when(() => mockStorage.getItem(
  //           key: LocalStorageKey.inProgressAllocAccCurrentPageNumber))
  //       .thenAnswer((_) => Future.value(repositoryImpl.pageSize));
  //
  //   when(() => mockAllocatedAccountSyncRepository
  //           .fetchAllocatedAccountsForOffline(yesterdayDate, repositoryImpl.pageSize, repositoryImpl.pageSize))
  //       .thenAnswer((_) => Future.value(Result.success(
  //           AllocatedAccountOfflineDataEntity(
  //               [allocatedAccountOfflineEntity1], 100))));
  //
  //   when(() => mockAllocatedAccountSyncRepository
  //       .clearOutDatedAccountsFromDB(currentDate)).thenAnswer((_) => true);
  //
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccSyncDate,
  //       value: currentDate)).thenAnswer((_) => Future.value(null));
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
  //       value: repositoryImpl.pageSize + repositoryImpl.pageSize)).thenAnswer((_) => Future.value(null));
  //
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.lastAllocAccSyncDate,
  //       value: currentDate)).thenAnswer((_) => Future.value(null));
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccSyncDate,
  //       value: null)).thenAnswer((_) => Future.value(null));
  //   when(() => mockStorage.setItem(
  //       key: LocalStorageKey.inProgressAllocAccCurrentPageNumber,
  //       value: null)).thenAnswer((_) => Future.value(null));
  //
  //   //act
  //   //assert
  //   verify(() => mockAllocatedAccountSyncRepository
  //       .clearOutDatedAccountsFromDB(currentDate));
  // });

  test(
      "startAccountSync, can sync, because last synced yesterday, and api got failed",
      () async {
    //arrange
    var yesterdayDate = DateTime.now().subtract(const Duration(days: 1));
    var currentDate = DateTimeHelper.dayOfToday();

    when(() => mockStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate))
        .thenAnswer((_) => Future.value(yesterdayDate));
    when(() => mockStorage.getItem(
            key: LocalStorageKey.inProgressAllocAccSyncDate))
        .thenAnswer((_) => Future.value(null));

    when(() =>
            mockAllocatedAccountSyncRepository.fetchAllocatedAccountsForOffline(
                yesterdayDate, 0, repositoryImpl.pageSize))
        .thenAnswer((_) => Future.value(Result.apiFailure("Bad Request")));

    //act
    //assert
    expect(repositoryImpl.isStartAccountSync, equals(false));
  });
}
