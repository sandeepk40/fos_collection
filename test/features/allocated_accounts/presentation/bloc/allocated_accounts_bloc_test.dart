import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/repository/models/result.dart';

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;

  late AllocatedAccountsBloc allocatedAccountsBloc;

  setUp(() {
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    allocatedAccountsBloc =
        AllocatedAccountsBloc(mockAllocatedAccountsRepository);
    // allocatedAccountsBloc.add(ResetAllocatedAccountListEvent());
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
    AllocatedAccountsReqEntity allocatedAccountsReqModel =
        AllocatedAccountsReqEntity();

    test('emits AllocatedAccountsInitialState when initialized', () {
      expect(
        allocatedAccountsBloc.state,
        AllocatedAccountsInitialState(),
      );
    });

    test(
        'emits AllocatedAccountsLoadedState when GetAllocatedAccountsEvent is added',
        () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts())
          .thenAnswer((_) async {
        return Success(AllocatedAccountDataEntity(
          listAllocatedAccounts,
          10,
        ));
      });
      // Act
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts());
      // Assert
      verify(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts());
    });

    blocTest<AllocatedAccountsBloc, AllocatedAccountsState>(
      'emits AllocatedAccountsLoadedState when GetAllocatedAccountsEvent is added',
      build: () {
        // Mock the behavior of your repository
        when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts())
            .thenAnswer((_) async {
          return Future.value(Result.success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )));
        });
        return allocatedAccountsBloc;
      },
      act: (bloc) {
        // Add the GetAllocatedAccountsEvent
        allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      },
      expect: () {
        // Expect the bloc to emit the following states in order
        return [
          AllocatedAccountsLoadedState(
            listAccounts: listAllocatedAccounts,
            loadMore: false,
            totalAllocatedAccounts: 10,
          ),
        ];
      },
    );
  });
}
