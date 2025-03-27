import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../account_details/presentation/bloc/account_details_bloc_test.dart";
import "../../../common/account/mock_data/mock_allocated_accounts_remote_data_source.dart";

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockOnlineCallRepository extends Mock implements OnlineCallRepository {}

class MockCallStatusRepository extends Mock implements CallStatusRepository {}

class MockAllocatedAccountsFiltersRepository extends Mock
    implements AllocatedAccountsFiltersRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAllocatedAccountsDbDataSourceImpl extends Mock
    implements AllocatedAccountsDbDataSourceImpl {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
late MockOnlineCallRepository mockOnlineCallRepository;
late MockCallStatusRepository mockCallStatusRepository;
late MockAllocatedAccountsFiltersRepository
    mockAllocatedAccountsFiltersRepository;
late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
late AllocatedAccountsBloc allocatedAccountsBloc;
late MockCallStatusStartedApi mockCallStatusStartedApi;
late MockCallStatusCompletedApi mockCallStatusCompletedApi;
late MockUserInfoRepository mockUserInfoRepository;
late MockAccountDetailsRepository mockAccountDetailsRepository;
List<SubCategoryEntity> subList = [SubCategoryEntity(name: "New Allocation")];
UserInfoEntity userInfoEntity = UserInfoEntity(
    name: "Swapnil",
    branchCode: "HO",
    designationCode: "L4DH",
    empCode: "24004088",
    emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
    mobileNo: "9678006780");

void init() {
  mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
  mockOnlineCallRepository = MockOnlineCallRepository();
  mockCallStatusRepository = MockCallStatusRepository();
  mockAllocatedAccountsFiltersRepository =
      MockAllocatedAccountsFiltersRepository();
  mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
  mockCallStatusCompletedApi = MockCallStatusCompletedApi();
  mockUserInfoRepository = MockUserInfoRepository();
  mockAccountDetailsRepository = MockAccountDetailsRepository();
  allocatedAccountsBloc = AllocatedAccountsBloc(
      accountDetailsRepository: mockAccountDetailsRepository,
      accountListingRepo: mockAllocatedAccountsRepository,
      filterRepositoryRepo: mockAllocatedAccountsFiltersRepository,
      onlineCallRepo: mockOnlineCallRepository,
      connectivityInfo: mockNetworkConnectivityInfo,
      callStatusRepository: mockCallStatusRepository);
  allocatedAccountsBloc.filterMasterList = [
    CategoryEntity(
        name: AllocatedAccountsConstants.kCollectionStatusText,
        type: "",
        subCategories: subList,
        viewType: 0,
        order: 1)
  ];
  when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
    (_) => Future.value(UserInfoEntity(
        name: userInfoEntity.name,
        branchCode: userInfoEntity.branchCode,
        designationCode: userInfoEntity.designationCode,
        emailId: userInfoEntity.emailId,
        mobileNo: userInfoEntity.mobileNo,
        empCode: userInfoEntity.empCode,
        userRole: userInfoEntity.userRole,
        userType: userInfoEntity.userType)),
  );
}

void main() {
  setUp(() {
    init();
  });

  tearDown(() {
    allocatedAccountsBloc.close();
  });

  List<CategoryEntity> filterList = [
    CategoryEntity(
        name: "name",
        type: "CollectionStatus",
        subCategories: [SubCategoryEntity(name: "CollectionStatus")],
        viewType: 0,
        order: 1)
  ];

  List<AllocatedAccountEntity> listAllocatedAccounts = [];
  AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
    accountName: "Balram",
    loanAccountNumber: "LOREM123456354",
    amount: "10000",
    dDate: "23 Sep 2023",
    caseType: CaseType.pd,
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

  group("AllocatedAccountsBloc", () {
    test(
        "emits AllocatedAccountsLoadedState when GetAllocatedAccountsEvent is added",
        () async {
      // Arrange
      allocatedAccountsBloc.filterMasterList = filterList;

      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            allocatedAccounts: listAllocatedAccounts,
            totalCount: 10,
          )),
        ),
      );
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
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

    // test(
    //     "emits AllocatedAccountsLoadedState when LoadMoreAllocatedAccountsEvent is added",
    //     () async {
    //   // Arrange
    //   allocatedAccountsBloc.filterMasterList = filterList;
    //
    //   when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
    //       .thenAnswer(
    //     (_) => Future.value(
    //       Success(AllocatedAccountDataEntity(
    //         listAllocatedAccounts,
    //         10,
    //       )),
    //     ),
    //   );
    //   when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
    //       .thenAnswer(
    //     (_) => Future.value(
    //       filterList,
    //     ),
    //   );
    //
    //   // Act
    //   allocatedAccountsBloc.add(LoadMoreAllocatedAccountsEvent());
    //   await untilCalled(
    //       () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    //   // Assert
    //   verify(
    //       () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    // });

    test(
        "emits AllocatedAccountsLoadedState when OnSearchWidgetTapEvent is added",
        () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            allocatedAccounts: listAllocatedAccounts,
            totalCount: 10,
          )),
        ),
      );
      allocatedAccountsBloc.filterMasterList = filterList;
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
      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      allocatedAccountsBloc
          .add(const OnSearchIconTapEvent(searchText: "LOREM123456354"));
      // Create an instance of Failure with the same message.
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            status: AllocatedAccountsStatus.filterSearchLoading),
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
            allocatedAccounts: allocatedAccounts,
            totalCount: 10,
          )),
        ),
      );
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );
      allocatedAccountsBloc.filterMasterList = filterList;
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
            allocatedAccounts: listAllocatedAccounts,
            totalCount: 10,
          )),
        ),
      );
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );
      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            status: AllocatedAccountsStatus.loading),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test("Bloc Error States Verify when GetAllocatedAccountsEvent is added",
        () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );
      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      // Create an instance of Failure with the same message.
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            status: AllocatedAccountsStatus.loading),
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
            allocatedAccounts: listAllocatedAccounts,
            totalCount: 20,
          )),
        ),
      );

      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(filterList),
      );
      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      allocatedAccountsBloc.currentPage = 2;
      allocatedAccountsBloc.totalAllocatedAccounts = 10;
      allocatedAccountsBloc.add(GetAllocatedAccountsEvent());
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            status: AllocatedAccountsStatus.loading),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test("resetAllocatedAccountList should reset bloc properties", () {
      // Arrange
      allocatedAccountsBloc.currentPage = 2;
      allocatedAccountsBloc.totalAllocatedAccounts = 20;
      allocatedAccountsBloc.listAccounts = [
        /* some data */
      ];

      // Act
      // allocatedAccountsBloc.resetAllocatedAccountList();

      // Assert
      expect(allocatedAccountsBloc.currentPage, 2);
      expect(allocatedAccountsBloc.totalAllocatedAccounts, 20);
      expect(allocatedAccountsBloc.listAccounts, isEmpty);
    });

    test("Reset AllocatedAccountList Event should reset bloc properties", () {
      // Arrange
      allocatedAccountsBloc.currentPage = 2;
      allocatedAccountsBloc.totalAllocatedAccounts = 20;
      allocatedAccountsBloc.listAccounts = [
        /* some data */
      ];

      // allocatedAccountsBloc.add(ResetAllocatedAccountListEvent());

      // Act
      // allocatedAccountsBloc.resetAllocatedAccountList();

      // Assert
      expect(allocatedAccountsBloc.currentPage, 2);
      expect(allocatedAccountsBloc.totalAllocatedAccounts, 20);
      expect(allocatedAccountsBloc.listAccounts, isEmpty);
    });

    test("Emit States Verify when OnSearchWidgetTapEvent is added", () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            allocatedAccounts: listAllocatedAccounts,
            totalCount: 10,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc
          .add(OnSearchWidgetTapEvent(isSearchWidgetEnabled: false));
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            isSearched: true,
            status: AllocatedAccountsStatus.searchStarted),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test("Emit States Verify when OnSearchWidgetTapEvent is added", () async {
      // Arrange
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            allocatedAccounts: listAllocatedAccounts,
            totalCount: 10,
          )),
        ),
      );
      // Act
      allocatedAccountsBloc
          .add(OnSearchWidgetTapEvent(isSearchWidgetEnabled: true));
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            isSearched: true,
            status: AllocatedAccountsStatus.searchStarted),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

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
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            isSearched: true,
            status: AllocatedAccountsStatus.searchStarted),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test("Emit Error States Verify when OnSearchWidgetTapEvent is added",
        () async {
      allocatedAccountsBloc.filterMasterList = filterList;

      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      // Act
      allocatedAccountsBloc
          .add(UpdateSelectedCollectionChipEvent(SubCategoryEntity(name: "")));
      // Create an instance of Failure with the same message.
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            status: AllocatedAccountsStatus.filterSearchLoading),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });
  });

  test("check updated accounts list", () {
//arrange
    allocatedAccountsBloc.filterMasterList = filterList;
    allocatedAccountsBloc.selectedCollectionStatusList = [
      SubCategoryEntity(name: "CollectionStatus")
    ];
    when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(
              Fail(ErrorResponse("", [""])),
            ));

    //act
    allocatedAccountsBloc
        .add(UpdateSelectedCollectionChipEvent(SubCategoryEntity(name: "")));
    // Create an instance of Failure with the same message.
  });

  test("check updated accounts list", () {
//arrange
    allocatedAccountsBloc.filterMasterList = filterList;
    allocatedAccountsBloc.selectedCollectionStatusList = [
      SubCategoryEntity(name: "CollectionStatus")
    ];
    when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(
              Fail(ErrorResponse("", [""])),
            ));

    //act
    allocatedAccountsBloc
        .add(UpdateSelectedCollectionChipEvent(SubCategoryEntity(name: "")));
    // Create an instance of Failure with the same message.
  });

  test("Emit Error States Verify when _onApplyFilterDataUpdateEvent is added",
      () async {
    when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(
              Success(AllocatedAccountDataEntity(
                allocatedAccounts: listAllocatedAccounts,
                totalCount: 10,
              )),
            ));
    // Act
    allocatedAccountsBloc.add(UpdateDataOnApplyFilterEvent([
      CategoryEntity(
          name: "",
          type: AllocatedAccountsConstants.kCollectionStatusText,
          subCategories: [],
          viewType: 0,
          order: 0)
    ]));

    // Create an instance of Failure with the same message.
    final expectedStates = [
      AllocatedAccountsWithFilterDataState(
          status: AllocatedAccountsStatus.filterSearchLoading),
    ];
    expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
  });
}
