import "dart:async";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/filter_category_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/search_filter_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}
late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
late AccountsSearchBloc accountsSearchBloc;
List<SubCategoryEntity> subList = [SubCategoryEntity(name: "CollectionStatus")];
List<CategoryEntity> filterList = [
  CategoryEntity(
      name: "name",
      type: "CollectionStatus",
      subCategories: [SubCategoryEntity(name: "CollectionStatus")],
      viewType: 0,
      order: 1)
];
FilterCategoryEntity listItemSort = FilterCategoryEntity(
    categoryName: AllocatedAccountsConstants.kSortBy,
    filterCategoryType: FilterCategoryType.sort);
FilterCategoryEntity listItemFilter = FilterCategoryEntity(
    categoryName: AllocatedAccountsConstants.kFilter,
    filterCategoryType: FilterCategoryType.filter);
SearchFilterEntity sfe =
    SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);

void init() {
  mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
  accountsSearchBloc = AccountsSearchBloc(
    accountListingRepo: mockAllocatedAccountsRepository,
  );
  accountsSearchBloc.filterMasterList = [
    CategoryEntity(
        name: AllocatedAccountsConstants.kCollectionStatusText,
        type: "",
        subCategories: subList,
        viewType: 0,
        order: 1)
  ];
}

void main() {
  setUp(() {
    init();
  });

  tearDown(() {
    accountsSearchBloc.close();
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
    riskRatingColor: AllocatedAccountsUtils.getRiskType(
            AllocatedAccountsConstants.kVeryLowRisk)
        .riskTypeColor,
    riskRatingText: AllocatedAccountsUtils.getRiskType(
            AllocatedAccountsConstants.kVeryLowRisk)
        .riskTypeText,
  );
  listAllocatedAccounts.add(allocatedAccountEntity);

  group("AccountsSearchBloc", () {
    test("api call success when OnSearchTypeEvent is added", () async {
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
      accountsSearchBloc.filterMasterList = filterList;
      // Act
      accountsSearchBloc.add(const OnSearchTypeEvent(searchText: "Rakesh"));
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));

    });

    test("filter customer name when OnSearchTypeEvent is added", () async {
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
      accountsSearchBloc.filterMasterList = filterList;
      // Act
      accountsSearchBloc.add(const OnSearchTypeEvent(searchText: "Rakesh"));

      final expectedStates = [
        AccountsSearchDataState(
            listAccounts: listAllocatedAccounts,
            filterListWithSelectedItems: filterList,
            collectionStatusList: subList,
            selectedFilterCount: 0,
            searchFilterModel: sfe,
            totalAllocatedAccounts: 10,
            isSearched: true,
            status: AccountsSearchStatus.onSearchsuccess,
            loadMore: false,
            searchText: "RAKESH"),
      ];
      expectLater(accountsSearchBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
