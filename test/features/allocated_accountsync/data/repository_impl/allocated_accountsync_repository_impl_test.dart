import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_offline_resp.dart';
import 'package:fos_collection/features/allocated_accountsync/data/repository_impl/allocated_account_offline_entity_mapper.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/entities/allocated_account_offline_entity.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fos_collection/features/allocated_accountsync/data/datasource/allocated_accountsync_api.dart';
import 'package:fos_collection/features/allocated_accountsync/data/datasource/allocated_accountsync_db_source_impl.dart';
import 'package:fos_collection/features/allocated_accountsync/data/repository_impl/allocated_accountsync_repository_impl.dart';
import 'package:network/repository/models/result.dart';

class MockAllocatedAccountSyncApi extends Mock
    implements AllocatedAccountSyncApi {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {}

void main() {
  late final AllocatedAccountSyncRepositoryImpl repositoryImpl;
  late final MockAllocatedAccountSyncApi mockApi;
  late final MockAllocatedAccountSyncDBSource mockDBSource;

  setUp(() {
    mockApi = MockAllocatedAccountSyncApi();
    mockDBSource = MockAllocatedAccountSyncDBSource();
    repositoryImpl = AllocatedAccountSyncRepositoryImpl(mockApi, mockDBSource);
  });

  tearDown(() {});

  test('fetchAllocatedAccountsForOffline, ', () async {
    // Arrange
    var resModel1 = AllocatedAccountOfflineModel(
        firstName: '',
        lastName: '',
        loanAccountNumber: '',
        riskRating: '',
        accountStatus: '');
    var resEntity1 = AllocatedAccountOfflineEntity(
      firstName: '',
      lastName: '',
      loanAccountNumber: '',
      riskRating: null,
      accountStatus: null,
      amount: 0,
      dDate: null,
    );
    var response = AllocatedAccountOfflineResp(
        status: 'success',
        data: AllocatedAccountOfflineDataResp(
            allocatedAccounts: [resModel1], totalCount: 100));
    when(() => mockApi.fetchAllocatedAccountsForOffline('12345', null, 0, 50))
        .thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeAllocatedAccounts(any()))
        .thenAnswer((_) => true);

    // Act
    Result<AllocatedAccountOfflineDataEntity> result = await repositoryImpl
        .fetchAllocatedAccountsForOffline('12345', null, 0, 50);
    // Expect
    verify(() => mockDBSource.storeAllocatedAccounts(any()));
    expect(result.status, Status.Success);
    expect(
        (result as Success<AllocatedAccountOfflineDataEntity>).data,
        AllocatedAccountOfflineDataEntity(
            [resEntity1], response.data.totalCount));
  });
}
