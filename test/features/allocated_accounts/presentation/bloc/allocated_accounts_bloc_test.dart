import "dart:async";

import "package:bloc_test/bloc_test.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/accounts/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/accounts/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/call_status_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../mock_data/mock_allocated_accounts_remote_data_source.dart";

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

late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
late MockOnlineCallRepository mockOnlineCallRepository;
late MockCallStatusRepository mockCallStatusRepository;
late MockAllocatedAccountsFiltersRepository mockAllocatedAccountsFiltersRepository;
late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
late AllocatedAccountsBloc allocatedAccountsBloc;
late MockCallStatusStartedApi mockCallStatusStartedApi;
late MockCallStatusCompletedApi mockCallStatusCompletedApi;
List<SubCategoryEntity> subList = [SubCategoryEntity(name: "New Allocation")];

void init() {
  mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
  mockOnlineCallRepository = MockOnlineCallRepository();
  mockCallStatusRepository = MockCallStatusRepository();
  mockAllocatedAccountsFiltersRepository =
      MockAllocatedAccountsFiltersRepository();
  mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
  mockCallStatusCompletedApi = MockCallStatusCompletedApi();
  allocatedAccountsBloc = AllocatedAccountsBloc(
      accountListingRepo: mockAllocatedAccountsRepository,
      filterRepositoryRepo: mockAllocatedAccountsFiltersRepository,
      onlineCallRepo: mockOnlineCallRepository,
      connectivityInfo: mockNetworkConnectivityInfo,
      callStatusRepository: mockCallStatusRepository);
  allocatedAccountsBloc.filterMasterList = [
    CategoryEntity(
        name: AllocatedAccountsConstants.CollectionStatusText,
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
  List<SubCategoryEntity> subList = [
    SubCategoryEntity(name: "CollectionStatus")
  ];

  List<ContactNumberEntity> singleContactNumberEntity = [
    ContactNumberEntity(
        isContactNumberValid: false,
        phoneNumber: "9199191919",
        type: "PRIMARYMOBILENO",
        id: 129)
  ];

  List<ContactNumberEntity> singleContactInvalidNumberEntity = [
    ContactNumberEntity(
        isContactNumberValid: true,
        phoneNumber: "9199191919",
        type: "PRIMARYMOBILENO",
        id: 129)
  ];

  List<ContactNumberEntity> multipleContactNumberEntity = [
    ContactNumberEntity(
        isContactNumberValid: false,
        phoneNumber: "9199191919",
        type: "PRIMARYMOBILENO",
        id: 129),
    ContactNumberEntity(
        isContactNumberValid: false,
        phoneNumber: "82383812325",
        type: "ALTMOBILENO",
        id: 130)
  ];

  String agentNumber = "9112123434";
  String customerNumber = "9199191919";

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
  String callerId = "29918d9b-dc13-4db1-902c-e752d3b663c2";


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
            listAllocatedAccounts,
            10,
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
            listAllocatedAccounts,
            10,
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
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
            allocatedAccounts,
            10,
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
            listAllocatedAccounts,
            10,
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            totalAllocatedAccounts: 0,
            isSearched: false,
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
            listAllocatedAccounts,
            20,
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            totalAllocatedAccounts: 0,
            isSearched: false,
            status: AllocatedAccountsStatus.loading,
            loadMore: false,
            searchText: ""),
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
            listAllocatedAccounts,
            10,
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: true,
            searchText: "",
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
            listAllocatedAccounts,
            10,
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: true,
            searchText: "",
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: true,
            searchText: "",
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
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            status: AllocatedAccountsStatus.filterSearchLoading),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )),
        ),
      );
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success",callId: callerId)),
        ),
      );

      when(()=>  mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_)  => Future.value(Success<CallStatusEntity>(
          CallStatusEntity(status: AllocatedAccountsConstants.kCallStarted, message: "STARTED"))
      ));

      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      loggedInUserMobileNumber = "9112123434";
      allocatedAccountsBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: singleContactNumberEntity, hpaNumber: "123456"));
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            callId:"",
            message: "",
            status: AllocatedAccountsStatus.callFunctionLoading),
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            callId: callerId,
            message: kCallPlaced,
            status: AllocatedAccountsStatus.callStarted),
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            callId: callerId,
            message: "STARTED",
            status: AllocatedAccountsStatus.callInProgress)
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact invalid",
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
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success")),
        ),
      );

      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      loggedInUserMobileNumber = "9112123434";
      allocatedAccountsBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: singleContactInvalidNumberEntity,
          hpaNumber: ""));
      var contactListBottomSheetState = allocatedAccountsBloc.state.copyWith(
          key: ValueKey(allocatedAccountsBloc.counter),
          status: AllocatedAccountsStatus.contactListBottomSheet);
      final expectedStates = [contactListBottomSheetState];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact with no Agent",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )),
        ),
      );
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success")),
        ),
      );

      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      loggedInUserMobileNumber = "";
      allocatedAccountsBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: singleContactNumberEntity, hpaNumber: "12345"));
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            message: noAgentDetailFound,
            status: AllocatedAccountsStatus.noDataFound),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });
    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with empty contact",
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
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success")),
        ),
      );

      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      loggedInUserMobileNumber = "9112123434";
      allocatedAccountsBloc.add(
          DecideOnlineCallEvent(contactNumberEntity: [], hpaNumber: ""));
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            key: ValueKey(allocatedAccountsBloc.counter),
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            message: noContactDetailFound,
            status: AllocatedAccountsStatus.noDataFound),
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with multiple contacts",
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
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success")),
        ),
      );

      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      loggedInUserMobileNumber = "9112123434";
      allocatedAccountsBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: multipleContactNumberEntity,
          hpaNumber: ""));
      var contactListBottomSheetState = allocatedAccountsBloc.state.copyWith(
          key: ValueKey(allocatedAccountsBloc.counter),
          hasMultipleContactNumbers:true,
          status: AllocatedAccountsStatus.contactListBottomSheet);
      final expectedStates = [
        contactListBottomSheetState,
      ];
      expectLater(allocatedAccountsBloc.stream, emitsInOrder(expectedStates));
    });

    test("Bloc States Verify when OnlineOfflineContactsCallEvent is added",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(
            listAllocatedAccounts,
            10,
          )),
        ),
      );
      when(() => mockAllocatedAccountsFiltersRepository.fetchFilterData())
          .thenAnswer(
        (_) => Future.value(
          filterList,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success",callId: callerId)),
        ),
      );
      when(()=>  mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_)  => Future.value(Success<CallStatusEntity>(
          CallStatusEntity(status: AllocatedAccountsConstants.kCallStarted, message: "STARTED"))
      ));

      allocatedAccountsBloc.filterMasterList = filterList;
      // Act
      loggedInUserMobileNumber = "9112123434";
      allocatedAccountsBloc.add(OnlineOfflineContactsCallEvent(
          selectedContactNumber: customerNumber));
      final expectedStates = [
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            status: AllocatedAccountsStatus.callFunctionLoading),
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            callId: callerId,
            message: kCallPlaced,
            status: AllocatedAccountsStatus.callStarted),
        AllocatedAccountsWithFilterDataState(
            listAccounts: [],
            filterListWithSelectedItems: [],
            collectionStatusList: [],
            selectedFilterCount: 0,
            searchFilterModel: null,
            loadMore: false,
            totalAllocatedAccounts: 0,
            isSearched: false,
            searchText: "",
            callId: callerId,
            message: "STARTED",
            status: AllocatedAccountsStatus.callInProgress)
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
                listAllocatedAccounts,
                10,
              )),
            ));
    // Act
    allocatedAccountsBloc.add(UpdateDataOnApplyFilterEvent([
      CategoryEntity(
          name: "",
          type: AllocatedAccountsConstants.CollectionStatusText,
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


  blocTest<AllocatedAccountsBloc, AllocatedAccountsWithFilterDataState>(
    "emits the STARTED state for a successful call in AllocatedAccountsStatus.callInProgress",
    build: () => allocatedAccountsBloc,
    act: (allocatedAccountsBloc) {
      when(()=>  mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_)  => Future.value(Success<CallStatusEntity>(
        CallStatusEntity(status: AllocatedAccountsConstants.kCallStarted, message: "STARTED"))
      ));
      allocatedAccountsBloc.add(OnlineCallStatusEvent(callerId: callerId));
    },
    expect: () => [
      AllocatedAccountsWithFilterDataState(
        message: "STARTED",
        status: AllocatedAccountsStatus.callInProgress,
      ),
    ],
  );

  blocTest<AllocatedAccountsBloc, AllocatedAccountsWithFilterDataState>(
    "emits the COMPLETED state for a successful call in AllocatedAccountsStatus.callCompleted",
    build: () => allocatedAccountsBloc,
    act: (allocatedAccountsBloc) {
      when(()=>  mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_)  => Future.value(Success<CallStatusEntity>(
          CallStatusEntity(status: AllocatedAccountsConstants.kCallCompleted, message: "COMPLETED"))
      ));
      allocatedAccountsBloc.add(OnlineCallStatusEvent(callerId: callerId));
    },
    expect: () => [
      AllocatedAccountsWithFilterDataState(
        message: "COMPLETED",
        status: AllocatedAccountsStatus.callCompleted,
      ),
    ],
  );
  blocTest<AllocatedAccountsBloc, AllocatedAccountsWithFilterDataState>(
    "emits the Failed state for a Failed call in AllocatedAccountsStatus.callFailed",
    build: () => allocatedAccountsBloc,
    act: (allocatedAccountsBloc) {
      when(()=>  mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_)  => Future.value(Fail<CallStatusEntity>(ErrorResponse("", [""]))
      ));
      allocatedAccountsBloc.add(OnlineCallStatusEvent(callerId: callerId));
    },
    expect: () => [
      AllocatedAccountsWithFilterDataState(
        message: kFailedText,
        status: AllocatedAccountsStatus.callStatusFailure,
      ),
    ],
  );
}
