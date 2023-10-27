
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/repository/models/result.dart';
import 'package:network/utils/connectivity_info.dart';

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAllocatedAccountsDbDataSourceImpl extends Mock
    implements AllocatedAccountsDbDataSourceImpl {}

void main() {
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  // late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  // late MockAllocatedAccountsDbDataSourceImpl mockAllocatedAccountsDbDataSource;

  late AllocatedAccountsBloc allocatedAccountsBloc;
  setUp(() {
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    // mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    // mockAllocatedAccountsDbDataSource = MockAllocatedAccountsDbDataSourceImpl();
    allocatedAccountsBloc = AllocatedAccountsBloc(
        accountListingRepo: mockAllocatedAccountsRepository);
    // allocatedAccountsBloc.add(ResetAllocatedAccountListEvent());
  });

  tearDown(() {
    allocatedAccountsBloc.close();
  });

  List<AllocatedAccountEntity> listAllocatedAccounts = [];
  AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
      accountName: 'Balram',
      loanAccountNumber: 'LOREM123456354',
      amount: '10000',
      dDate: '23 Sep 2023',
      caseType: CaseType.PD,
      ccReferred: true,
      openingDPD: '10',
      currentDPD: '20');
  listAllocatedAccounts.add(allocatedAccountEntity);
  AllocatedAccountDataEntity allocatedAccountDataEntity =
      AllocatedAccountDataEntity(
          listAllocatedAccounts, listAllocatedAccounts.length);

  group('AllocatedAccountsBloc', () {

    // test('emits AllocatedAccountsInitialState when initialized', () {
    //   expect(
    //     allocatedAccountsBloc.state,
    //     AllocatedAccountsInitialState(),
    //   );
    // });
    //
    // test('close does not emit new states', () {
    //   expectLater(
    //     allocatedAccountsBloc.state,
    //     emitsInOrder([AllocatedAccountsInitialState(), emitsDone]),
    //   );
    //   allocatedAccountsBloc.close();
    // });

    AllocatedAccountsReqEntity allocatedAccountsReqEntity = AllocatedAccountsReqEntity(pageNumber: 1,pageSize: 10);

    blocTest<AllocatedAccountsBloc, AllocatedAccountsState>(
      'Emit Loaded State',
      build: () {
        // Mock the behavior of your repository
        when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(accountListingReqModel: allocatedAccountsReqEntity)).thenAnswer((_) async {
          return Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          ));
        });
        // when(mockLeadRepository.createSecondaryApplicant("123", createCustomerReq))
        //     .thenAnswer((_) async => Result.success(createCustomerResp));
        return AllocatedAccountsBloc(
            accountListingRepo: mockAllocatedAccountsRepository);
      },
      act: (bloc) {
        bloc.add(GetAllocatedAccountsEvent());
      },
      expect: () => <AllocatedAccountsState>[
        AllocatedAccountsLoadedState(
            listAccounts: listAllocatedAccounts,
            loadMore: false,
            totalAllocatedAccounts: 10
            ),
      ],
    );

  });
}
