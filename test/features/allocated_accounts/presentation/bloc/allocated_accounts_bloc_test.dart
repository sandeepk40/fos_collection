import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAllocatedAccountsDbDataSourceImpl extends Mock
    implements AllocatedAccountsDbDataSourceImpl {}

void main() {
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late AllocatedAccountsBloc allocatedAccountsBloc;
  setUp(() {
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    allocatedAccountsBloc =
        AllocatedAccountsBloc(mockAllocatedAccountsRepository);
    // allocatedAccountsBloc.add(ResetAllocatedAccountListEvent());
  });

  tearDown(() {
    allocatedAccountsBloc.close();
  });

  List<AllocatedAccountEntity> listAllocatedAccounts = [];
  AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
    accountName: "Balram",
    loanAccountNumber: "LOREM123456354",
    amount: "10000",
    dDate: "23 Sep 2023",
    caseType: CaseType.PD,
    ccReferred: true,
    openingDPD: "10",
    currentDPD: "20",
    riskRatingColor:
        CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
            .riskTypeColor,
    riskRatingText:
        CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
            .riskTypeText,
  );
  listAllocatedAccounts.add(allocatedAccountEntity);

  group("AllocatedAccountsBloc", () {
    test(
        "emits AllocatedAccountsLoadedState when GetAllocatedAccountsEvent is added",
        () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    });

    test(
        "emits AllocatedAccountsLoadedState when OnSearchIconTapEvent is added",
        () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc
          .add(const OnSearchIconTapEvent(searchText: "LOREM123456354"));
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    });

    test("Emit Error States Verify when OnSearchIconTapEvent is added",
        () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      // Act
      allocatedAccountsBloc
          .add(const OnSearchIconTapEvent(searchText: "LOREM123456354"));
      // Create an instance of Failure with the same message.
      final expectedStates = [
        const AllocatedAccountsErrorState(""),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AllocatedAccountsLoadedState with Allocated Accounts List Empty when GetAllocatedAccountsEvent is added",
        () async {
      // Arrange
      List<AllocatedAccountEntity> allocatedAccounts = [];
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            allocatedAccounts,
            10,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    });

    test("Bloc States Verify when GetAllocatedAccountsEvent is added",
        () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      final expectedStates = [
        AllocatedAccountsInitialState(),
        AllocatedAccountsLoadedState(
            listAccounts: listAllocatedAccounts,
            loadMore: false,
            totalAllocatedAccounts: 10)
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test("Bloc Error States Verify when GetAllocatedAccountsEvent is added",
        () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      // Act
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      // Create an instance of Failure with the same message.
      final expectedStates = [
        AllocatedAccountsInitialState(),
        const AllocatedAccountsErrorState(""),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify with CurrentPage 2 when GetAllocatedAccountsEvent is added",
        () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            20,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc.currentPage = 2;
      allocatedAccountsBloc.totalAllocatedAccounts = 10;
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      final expectedStates = [
        AllocatedAccountsLoadedState(
            listAccounts: listAllocatedAccounts,
            loadMore: true,
            totalAllocatedAccounts: 10),
        AllocatedAccountsLoadedState(
            listAccounts: listAllocatedAccounts,
            loadMore: false,
            totalAllocatedAccounts: 20),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test("resetAllocatedAccountList should reset bloc properties", () {
      // Arrange
      allocatedAccountsBloc.currentPage = 2;
      allocatedAccountsBloc.totalAllocatedAccounts = 20;
      allocatedAccountsBloc.isApiCall = true;
      allocatedAccountsBloc.listAccounts = [/* some data */];

      // Act
      allocatedAccountsBloc.resetAllocatedAccountList();

      // Assert
      expect(allocatedAccountsBloc.currentPage, 1);
      expect(allocatedAccountsBloc.totalAllocatedAccounts, 0);
      expect(allocatedAccountsBloc.isApiCall, false);
      expect(allocatedAccountsBloc.listAccounts, isEmpty);
    });

    test("Reset AllocatedAccountList Event should reset bloc properties", () {
      // Arrange
      allocatedAccountsBloc.currentPage = 2;
      allocatedAccountsBloc.totalAllocatedAccounts = 20;
      allocatedAccountsBloc.isApiCall = true;
      allocatedAccountsBloc.listAccounts = [/* some data */];

      allocatedAccountsBloc.add(ResetAllocatedAccountListEvent());

      // Act
      allocatedAccountsBloc.resetAllocatedAccountList();

      // Assert
      expect(allocatedAccountsBloc.currentPage, 1);
      expect(allocatedAccountsBloc.totalAllocatedAccounts, 0);
      expect(allocatedAccountsBloc.isApiCall, false);
      expect(allocatedAccountsBloc.listAccounts, isEmpty);
    });

    test("Emit States Verify when OnSearchWidgetTapEvent is added", () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc
          .add(OnSearchWidgetTapEvent(isSearchWidgetEnabled: false));
      final expectedStates = [
        AllocatedAccountsLoadedState(
            listAccounts: listAllocatedAccounts,
            loadMore: false,
            totalAllocatedAccounts: 10)
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    // NOTE:Fix It
    // test('Emit States Verify when OnSearchWidgetTapEvent is added', () async {
    //   // Arrange
    //   when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
    //       .thenAnswer(
    //     (_) => Future.value(
    //       Success(AllocatedAccountDataEntity(
    //         listAllocatedAccounts,
    //         10,
    //       )),
    //     ),
    //   );
    //   // Act
    //   allocatedAccountsBloc
    //       .add(OnSearchWidgetTapEvent(isSearchWidgetEnabled: true));
    //   final expectedStates = [
    //     SearchTapState(),
    //     AllocatedAccountsLoadedState(
    //         listAccounts: listAllocatedAccounts,
    //         loadMore: false,
    //         totalAllocatedAccounts: 10)
    //   ];
    //   expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    // });

    test("Emit Error States Verify when OnSearchWidgetTapEvent is added",
        () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      // Act
      allocatedAccountsBloc
          .add(OnSearchWidgetTapEvent(isSearchWidgetEnabled: false));
      // Create an instance of Failure with the same message.
      final expectedStates = [
         const AllocatedAccountsErrorState(""),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
