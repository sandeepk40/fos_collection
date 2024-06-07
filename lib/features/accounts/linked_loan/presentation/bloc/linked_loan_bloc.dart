import "dart:async";
import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:dls/widgets/filter/domain/filter_category_entity.dart";
import "package:dls/widgets/filter/domain/search_filter_entity.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../common/latlong/data/datasource/remote/lat_long_api.dart";
import "../../../../common/latlong/data/model/lat_long_response_model.dart";
import "../../../../common/latlong/data/repository_imp/lat_long_repository_impl.dart";
import "../../../../common/latlong/domain/repositories/lat_long_repository.dart";
import "../../../../common/user/user_info_imports.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../data/datasource/remote/linked_loan_api.dart";
import "../../data/datasource/remote/linked_loan_executive_api.dart";
import "../../data/datasource/remote/linked_loan_filter_api.dart";
import "../../data/repository_imp/linked_loan_executive_repository_impl.dart";
import "../../domain/entities/linked_loan_executive_entity.dart";
import "../../domain/entities/linked_loan_request_entity.dart";
import "../../data/repository_imp/linked_loan_filter_repository_impl.dart";
import "../../data/repository_imp/linked_loan_repository_impl.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "../../domain/repositories/linked_loan_executive_repository.dart";
import "../../domain/repositories/linked_loan_filter_repository.dart";
import "../../domain/repositories/linked_loan_repository.dart";
import "../../linked_loan_constants.dart";

part "linked_loan_event.dart";
part "linked_loan_state.dart";

class LinkedLoanBloc extends Bloc<LinkedLoanEvent, LinkedLoanState> {
  late LinkedLoanRepository linkedLoanRepository;
  late LinkedLoanFilterRepository linkedLoanFilterRepository;
  late LinkedLoanExecutiveRepository linkedLoanExecutiveRepository;
  List<CategoryEntity> filterMasterList = [];
  List<SubCategoryEntity> selectedCollectionStatusList = [];
  late LinkedLoanRequestEntity linkedLoanRequestEntity;
  LinkedLoanDataEntity? linkedLoanDataEntity = LinkedLoanDataEntity();
  late LatLongRepository latLongRepository;
  late UserInfoRepository userInfoRepository;

  LinkedLoanBloc({
    LinkedLoanRepository? linkedLoanRepository,
    LinkedLoanFilterRepository? linkedLoanFilterRepository,
    LinkedLoanExecutiveRepository? linkedLoanExecutiveRepository,
    LatLongRepository? latLongRepo,
    UserInfoRepository? userInfoRepository,
  }) : super(LinkedLoanState(status: LinkedLoanStatus.initial)) {
    this.linkedLoanRepository = linkedLoanRepository ??
        LinkedLoanRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          linkedLoanApi: LinkedLoanApi(
            CollectionNetworkClient().dio,
            // DioHelper.getDioClientMockoon(),
          ),
        );
    this.linkedLoanFilterRepository = linkedLoanFilterRepository ??
        LinkedLoanFilterRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          linkedLoanFilterApi: LinkedLoanFilterApi(
            CollectionNetworkClient().dio,
            // DioHelper.getDioClientMockoon(),
          ),
        );
    latLongRepository = latLongRepo ??
        LatLongRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            latLongApi: LatLongApi(CollectionNetworkClient().dio));
    this.linkedLoanExecutiveRepository = linkedLoanExecutiveRepository ??
        LinkedLoanExecutiveRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          linkedLoanExecutiveApi: LinkedLoanExecutiveApi(
            CollectionNetworkClient().dio,
            //DioHelper.getDioClientMockoon(),
          ),
        );
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));

    on<LinkedLoanInitialEvent>(_onInitialEvent);
    on<UpdateSelectedChipEvent>(_onCollectionChipTapped);
    on<UpdateDataOnApplyFilterListEvent>(_onApplyFilterDataUpdateEvent);
    on<FilterRefreshEvent>(_onFilterRefreshEvent);
    on<OnSearchWidgetTapEvent>(_onTapSearchIcon);
    on<LoadMoreLinkedLoansEvent>(_onFetchLoadMoreLinkedLoans);
    on<OnExecutiveCallTapEvent>(_onExecutiveCallTapEvent);
    on<SearchBarSearchIconTapEvent>(_onSearchBarSearchIconTapEvent);
    on<GetLatLongEvent>(_getLatLong);
    on<FetchLinkedLoanEvent>(_fetchLinkedLoans);
  }

  void _handleFailure(
      Emitter<LinkedLoanState> emit, Fail failure, LinkedLoanStatus status,
      {bool? isSearch = false}) {
    emit(state.copyWith(
        isSearched: isSearch,
        errorMessage: failure.errorMessage ?? "",
        status: status));
  }

  //Filter Refresh
  FutureOr<void> _onFilterRefreshEvent(
      FilterRefreshEvent event, Emitter<LinkedLoanState> emit) async {
    _updateFilterAndLinkedLoansData(emit, LinkedLoanStatus.success);
  }

  //Search Started
  FutureOr<void> _onTapSearchIcon(
      OnSearchWidgetTapEvent event, Emitter<LinkedLoanState> emit) async {
    linkedLoanDataEntity?.linkedLoans?.clear();
    _resetFilterMasterDataOnSearch();
    emit(state.copyWith(
      isSearched: !state.isSearched,
      status: LinkedLoanStatus.searchStarted,
      linkedLoanDataEntity: linkedLoanDataEntity,
    ));
  }

  FutureOr<void> _onInitialEvent(
      LinkedLoanInitialEvent event, Emitter<LinkedLoanState> emit) async {
    final accountDetail = event.accountDetailsEntity;
    emit(state.copyWith(
      status: LinkedLoanStatus.loading,
      userName: accountDetail.borrowerDetailsEntity?.isIndividual ?? false
          ? accountDetail.borrowerDetailsEntity?.name()
          : accountDetail.borrowerDetailsEntity?.entityName,
    ));
    bool isSearch = false;
    await _getLinkedLoanRequest(accountDetail);

    if (filterMasterList.isEmpty) {
      final Result<List<CategoryEntity>> result =
          await linkedLoanFilterRepository.fetchLinkedLoansFilterData();

      if (result is Success<List<CategoryEntity>>) {
        filterMasterList.clear();
        filterMasterList = result.data;
        if (event.preSelectedCategories.isNotEmpty) {
          _updateMasterFilterListFromPreSelectedFilters(
              event.preSelectedCategories);
          final selectedFilterData = _getSelectedFilterData(filterMasterList);
          linkedLoanRequestEntity.contactStatus =
              selectedFilterData[LinkedLoanConstants.kContractStatus];
          linkedLoanRequestEntity.businessLine =
              selectedFilterData[LinkedLoanConstants.kBusinessLine];
          linkedLoanRequestEntity.executiveSapCode =
              selectedFilterData[LinkedLoanConstants.kExecutive];
        }
      } else if (result is Fail) {
        _handleFailure(emit, result as Fail, LinkedLoanStatus.failure);
      }

      if (event.preSelectedSearch != "") {
        linkedLoanRequestEntity.searchText = event.preSelectedSearch;
        isSearch = true;
      }

      final userInfoEntity = await userInfoRepository.getUserInfo();
      await _fetchLinkedLoanAccounts(emit, isSearch: isSearch);
      emit(state.copyWith(
          isSupervisor: userInfoEntity.isSupervisor(),
          status: LinkedLoanStatus.success));
      await _getExecutivesList(
          clusterId: accountDetail.customerDetailsEntity?.clusterId ?? "",
          userId: userInfoEntity.empCode ?? "",
          emit: emit);
    }
    _updateFilterAndLinkedLoansData(emit, LinkedLoanStatus.success);
  }

  FutureOr<void> _fetchLinkedLoans(
      FetchLinkedLoanEvent event, Emitter<LinkedLoanState> emit) async {
    emit(state.copyWith(status: LinkedLoanStatus.loading));
    await _getLinkedLoanRequest(event.accountDetailsEntity);
    if (event.isBackFromSearch ?? false) {
      filterMasterList.clear();
      final Result<List<CategoryEntity>> result =
          await linkedLoanFilterRepository.fetchLinkedLoansFilterData();
      if (result is Success<List<CategoryEntity>>) {
        filterMasterList = result.data;
      } else if (result is Fail) {
        _handleFailure(emit, result as Fail, LinkedLoanStatus.failure);
      }
      final userInfoEntity = await userInfoRepository.getUserInfo();
      await _fetchLinkedLoanAccounts(emit);
      emit(state.copyWith(
          isSupervisor: userInfoEntity.isSupervisor(),
          status: LinkedLoanStatus.success));
      await _getExecutivesList(
          clusterId:
              event.accountDetailsEntity.customerDetailsEntity?.clusterId ?? "",
          userId: userInfoEntity.empCode ?? "",
          emit: emit);
      _updateFilterAndLinkedLoansData(emit, LinkedLoanStatus.success);
    } else {
      final selectedFilterData = _getSelectedFilterData(filterMasterList);
      linkedLoanRequestEntity.contactStatus =
          selectedFilterData[LinkedLoanConstants.kContractStatus];
      linkedLoanRequestEntity.businessLine =
          selectedFilterData[LinkedLoanConstants.kBusinessLine];
      linkedLoanRequestEntity.executiveSapCode =
          selectedFilterData[LinkedLoanConstants.kExecutive];
      await _fetchLinkedLoanAccounts(emit);
      _updateFilterAndLinkedLoansData(emit, LinkedLoanStatus.success);
    }
  }

  Future<void> _getLinkedLoanRequest(AccountDetailsEntity accountDetail) async {
    if (accountDetail.customerDetailsEntity?.clusterId != null &&
        accountDetail.hpaNumber != null) {
      _resetLinkedLoanEntity();

      linkedLoanRequestEntity = LinkedLoanRequestEntity(
        clusterId: accountDetail.customerDetailsEntity!.clusterId!,
        hpaNo: accountDetail.hpaNumber!,
        pageNumber: 1,
        pageSize: LinkedLoanConstants.kPageSize,
      );
    }
  }

  Future<void> _getExecutivesList(
      {required String clusterId,
      required String userId,
      required Emitter<LinkedLoanState> emit}) async {
    emit(state.copyWith(status: LinkedLoanStatus.loading));
    final Result<LinkedLoanExecutiveListEntity> result =
        await linkedLoanExecutiveRepository.fetchLinkedExecutives(
            clusterId: clusterId);
    if (result is Success<LinkedLoanExecutiveListEntity>) {
      final List<LinkedLoanExecutiveEntity> linkedLoanExecutiveList =
          result.data.linkedLoanExecutiveList;
      List<SubCategoryEntity> subFilterList = [];
      subFilterList.add(SubCategoryEntity(name: kSelectAll));
      subFilterList.add(SubCategoryEntity(name: kMyContracts, value: userId));
      final executivesList = linkedLoanExecutiveList
          .map((e) => SubCategoryEntity(
              name: e.executiveName ?? "-", value: e.executiveSapCode ?? "-"))
          .toList()
        ..sort((a, b) => a.name.compareTo(b.name));
      subFilterList.addAll(executivesList);
      filterMasterList.add(CategoryEntity(
        name: LinkedLoanConstants.kExecutive,
        type: LinkedLoanConstants.kExecutive,
        subCategories: subFilterList,
        viewType: 0,
        order: LinkedLoanConstants.kExecutiveOrder,
      ));
      filterMasterList.sort((a, b) => a.order.compareTo(b.order));

      emit(state.copyWith(
          linkedLoanExecutiveList: linkedLoanExecutiveList,
          status: LinkedLoanStatus.success));
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail, LinkedLoanStatus.failure);
    }
  }

  void _resetLinkedLoanEntity() {
    linkedLoanDataEntity?.customerName = null;
    linkedLoanDataEntity?.totalNoOfAccounts = null;
    linkedLoanDataEntity?.totalNoOfAccountsToDisplay = null;
    linkedLoanDataEntity?.linkedLoans = [];
  }

  Future<void> _fetchLinkedLoanAccounts(Emitter<LinkedLoanState> emit,
      {bool isSearch = false}) async {
    final Result<LinkedLoanDataEntity> linkedLoanResult =
        await linkedLoanRepository.fetchLinkedLoans(linkedLoanRequestEntity);

    if (linkedLoanResult is Success<LinkedLoanDataEntity>) {
      final linkedLoanData = linkedLoanResult.data;
      if (linkedLoanRequestEntity.pageNumber == 1) {
        if (!isSearch) {
          linkedLoanDataEntity?.totalNoOfAccountsToDisplay =
              linkedLoanData.totalNoOfAccountsToDisplay;
        }
        linkedLoanDataEntity?.totalNoOfAccounts =
            linkedLoanData.totalNoOfAccounts;
        linkedLoanDataEntity?.linkedLoans = linkedLoanData.linkedLoans;
        linkedLoanDataEntity?.customerName = linkedLoanData.customerName;
        linkedLoanDataEntity?.contactNumberList =
            linkedLoanData.contactNumberList;
        updateContactIndex();
        linkedLoanDataEntity?.contactAddressList =
            linkedLoanData.contactAddressList;
        updateAddressIndex();
      } else {
        linkedLoanDataEntity?.linkedLoans
            ?.addAll(linkedLoanData.linkedLoans ?? []);
      }

      emit(state.copyWith(
          linkedLoanDataEntity: linkedLoanDataEntity,
          isSearched: isSearch,
          loadMore: false,
          status: LinkedLoanStatus.success));
    } else if (linkedLoanResult is Fail) {
      _handleFailure(emit, linkedLoanResult as Fail, LinkedLoanStatus.failure,
          isSearch: isSearch);
    }
  }

  //Load More records
  FutureOr<void> _onFetchLoadMoreLinkedLoans(
      LinkedLoanEvent event, Emitter<LinkedLoanState> emit) async {
    if (linkedLoanDataEntity?.totalNoOfAccounts !=
        linkedLoanDataEntity?.linkedLoans?.length) {
      emit(state.copyWith(
        loadMore: !state.loadMore,
      ));
      linkedLoanRequestEntity.pageNumber =
          (linkedLoanRequestEntity.pageNumber ?? 0) + 1;
      await _fetchLinkedLoanAccounts(emit);
    }
  }

  // On Search reset the filter
  void _resetFilterMasterDataOnSearch() {
    //Reset Filter Data
    if (filterMasterList.isNotEmpty) {
      for (var filterCat in filterMasterList) {
        filterCat.filterSelectedCount = 0;
        filterCat.subCategories =
            _getResetSubFilterData(filterCat.subCategories!);
      }
    }
    //Reset Selected Collection List
    selectedCollectionStatusList.clear();
  }

  List<SubCategoryEntity> _getResetSubFilterData(
      List<SubCategoryEntity> sourceSubList) {
    List<SubCategoryEntity> subFilterList = [];
    if (sourceSubList.isNotEmpty) {
      for (var element in sourceSubList) {
        subFilterList.add(SubCategoryEntity(name: element.name));
      }
    }
    return subFilterList;
  }

  // on apply filters
  FutureOr<void> _onApplyFilterDataUpdateEvent(
      UpdateDataOnApplyFilterListEvent event,
      Emitter<LinkedLoanState> emit) async {
    linkedLoanRequestEntity.pageNumber = 1;
    linkedLoanRequestEntity.searchText = null;
    _resetLinkedLoanEntity();

    emit(state.copyWith(status: LinkedLoanStatus.filterAndSearchLoading));
    List<CategoryEntity> filterList = event.filterData;
    if (filterList.isNotEmpty) {
      filterMasterList = filterList;
    }
    selectedCollectionStatusList.clear();
    _updateSelectedCollectionStatusListFromMasterFilterList();
    final selectedFilterData = _getSelectedFilterData(filterMasterList);
    linkedLoanRequestEntity.contactStatus =
        selectedFilterData[LinkedLoanConstants.kContractStatus];
    linkedLoanRequestEntity.businessLine =
        selectedFilterData[LinkedLoanConstants.kBusinessLine];
    linkedLoanRequestEntity.executiveSapCode =
        selectedFilterData[LinkedLoanConstants.kExecutive];

    await _fetchLinkedLoanAccounts(emit);
    _updateFilterAndLinkedLoansData(emit, LinkedLoanStatus.success);
  }

  void _updateSelectedCollectionStatusListFromMasterFilterList() {
    selectedCollectionStatusList.clear();
    if (filterMasterList.isNotEmpty) {
      for (var catFilter in filterMasterList) {
        if (catFilter.type == LinkedLoanConstants.kContractStatus) {
          for (var subFilter in catFilter.subCategories!) {
            if (subFilter.isOptionSelected) {
              selectedCollectionStatusList.add(SubCategoryEntity(
                  value: subFilter.value,
                  name: subFilter.name,
                  isOptionSelected: subFilter.isOptionSelected,
                  isApplied: subFilter.isApplied));
            }
          }
          break;
        }
      }
    }
  }

  FutureOr<void> _onCollectionChipTapped(
      UpdateSelectedChipEvent event, Emitter<LinkedLoanState> emit) async {
    linkedLoanRequestEntity.pageNumber = 1;
    linkedLoanRequestEntity.searchText = null;
    _resetLinkedLoanEntity();

    emit(state.copyWith(status: LinkedLoanStatus.filterAndSearchLoading));
    int selectedIndex = -1;
    SubCategoryEntity collectionChip = event.selectedChip;
    if (selectedCollectionStatusList.isNotEmpty) {
      for (var index = 0;
          index < selectedCollectionStatusList.length;
          ++index) {
        if (selectedCollectionStatusList[index].name == collectionChip.name) {
          selectedIndex = index;
          break;
        }
      }
    }
    if (selectedIndex != -1) {
      selectedCollectionStatusList.removeAt(selectedIndex);
    } else {
      collectionChip.isApplied = true;
      collectionChip.isOptionSelected = true;
      selectedCollectionStatusList.add(collectionChip);
    }
    _updateMasterFilterListFromCollectionChips(selectedCollectionStatusList);

    final selectedFilterData = _getSelectedFilterData(filterMasterList);
    linkedLoanRequestEntity.contactStatus =
        selectedFilterData[LinkedLoanConstants.kContractStatus];
    linkedLoanRequestEntity.businessLine =
        selectedFilterData[LinkedLoanConstants.kBusinessLine];
    linkedLoanRequestEntity.executiveSapCode =
        selectedFilterData[LinkedLoanConstants.kExecutive];

    await _fetchLinkedLoanAccounts(emit);

    _updateFilterAndLinkedLoansData(
      emit,
      LinkedLoanStatus.success,
    );
  }

  void _updateMasterFilterListFromCollectionChips(
      List<SubCategoryEntity> colStatusList) {
    if (filterMasterList.isNotEmpty) {
      for (var catFilter in filterMasterList) {
        if (catFilter.type == LinkedLoanConstants.kContractStatus) {
          catFilter.filterSelectedCount = colStatusList.length;
          for (var subFilter in catFilter.subCategories!) {
            bool isRecordUpdated = false;
            if (colStatusList.isNotEmpty) {
              for (var element in colStatusList) {
                if (subFilter.name == element.name) {
                  subFilter.isOptionSelected = element.isOptionSelected;
                  subFilter.isApplied = element.isApplied;
                  isRecordUpdated = true;
                  break;
                }
              }
            }
            if (!isRecordUpdated) {
              subFilter.isOptionSelected = false;
              subFilter.isApplied = false;
            }
          }
          break;
        }
      }
    }
  }

  void _updateMasterFilterListFromPreSelectedFilters(List<String> filters) {
    if (filterMasterList.isNotEmpty) {
      bool isRecordUpdated = false;
      for (var catFilter in filterMasterList) {
        if (catFilter.type == LinkedLoanConstants.kContractStatus) {
          catFilter.filterSelectedCount = filters.length;
          for (var subFilter in catFilter.subCategories!) {
            isRecordUpdated = false;
            if (filters.isNotEmpty) {
              for (var element in filters) {
                if (subFilter.name == element) {
                  subFilter.isOptionSelected = true;
                  subFilter.isApplied = true;
                  isRecordUpdated = true;
                  selectedCollectionStatusList.add(subFilter);
                }
              }
            }
            if (!isRecordUpdated) {
              subFilter.isOptionSelected = false;
              subFilter.isApplied = false;
            }
          }
          break;
        }
      }
    }
  }

  Map<String, String?> _getSelectedFilterData(
      List<CategoryEntity> selectedFilters) {
    var selectedFilterData = <String, String?>{};
    if (selectedFilters.isNotEmpty) {
      for (var category in selectedFilters) {
        category.subCategories?.forEach((element) {
          element.isApplied = element.isOptionSelected;
        });
        final List<String>? subCategory = category.subCategories
            ?.where((element) => element.isOptionSelected)
            .toList()
            .map((e) => e.name)
            .toList();
        if (subCategory?.isNotEmpty ?? false) {
          if (category.name.toLowerCase() ==
              LinkedLoanConstants.kExecutive.toLowerCase()) {
            final List<String>? executivesSelectedCodesList = category
                .subCategories
                ?.where((element) => element.isOptionSelected)
                .toList()
                .map((e) => e.value)
                .toList();
            executivesSelectedCodesList?.remove("");
            selectedFilterData[category.type] =
                executivesSelectedCodesList?.join(", ");
          } else {
            selectedFilterData[category.type] = subCategory?.join(", ");
          }
        } else {
          selectedFilterData[category.type] = null;
        }
      }
    }
    return selectedFilterData;
  }

  List<SubCategoryEntity> _getChipsListList(
      List<CategoryEntity> filterMasterData) {
    List<SubCategoryEntity> collectionStatusMasterData = [];
    try {
      collectionStatusMasterData = filterMasterList
              .firstWhere((element) =>
                  element.type == LinkedLoanConstants.kContractStatus)
              .subCategories ??
          [];
    } catch (_) {
      // No data found
    }

    List<SubCategoryEntity> collectionStatusData = [];
    if (collectionStatusMasterData.isNotEmpty) {
      for (var element in collectionStatusMasterData) {
        collectionStatusData.add(SubCategoryEntity(
            value: element.value,
            name: element.name,
            isOptionSelected: element.isOptionSelected,
            isApplied: element.isApplied));
      }
    }
    return collectionStatusData;
  }

  List<SubCategoryEntity> _getNewSubFilterCatData(
      List<SubCategoryEntity> sourceSubList, CategoryEntity categoryEntity) {
    List<SubCategoryEntity> subFilterList = [];
    if (sourceSubList.isNotEmpty) {
      for (var element in sourceSubList) {
        subFilterList.add(SubCategoryEntity(
            value: element.value,
            name: element.name,
            isOptionSelected: element.isOptionSelected,
            isApplied: element.isApplied));
      }
    }
    return subFilterList;
  }

  List<CategoryEntity>? _getFilterDataDeepCopy(
      List<CategoryEntity> sourceFilterList) {
    List<CategoryEntity>? deepCopyFilterData = [];
    if (sourceFilterList.isNotEmpty) {
      for (var filterCat in sourceFilterList) {
        List<SubCategoryEntity> newSubCatData =
            _getNewSubFilterCatData(filterCat.subCategories ?? [], filterCat);

        CategoryEntity newCategoryData = CategoryEntity(
          name: filterCat.name,
          type: filterCat.type,
          order: filterCat.order,
          viewType: filterCat.viewType,
          subCategories: newSubCatData,
        );
        newCategoryData.filterSelectedCount = filterCat.filterSelectedCount;
        deepCopyFilterData.add(newCategoryData);
      }
    }
    return deepCopyFilterData;
  }

  int _getFilterCounts(List<CategoryEntity> filterList) {
    int count = 0;
    if (filterList.isNotEmpty) {
      for (var category in filterList) {
        if (category.viewType != 2) {
          count = count + category.filterSelectedCount;
        }
      }
    }

    return count;
  }

  FutureOr<void> _updateFilterAndLinkedLoansData(
      Emitter<LinkedLoanState> emit, LinkedLoanStatus status) async {
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
      categoryName: LinkedLoanConstants.kFilter,
      filterCategoryType: FilterCategoryType.filter,
    );
    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter);

    List<CategoryEntity>? totalFilterList =
        _getFilterDataDeepCopy(filterMasterList);
    List<SubCategoryEntity> chipsList = _getChipsListList(filterMasterList);
    int selectedFilterCount = _getFilterCounts(filterMasterList);

    emit(state.copyWith(
        filterListWithSelectedItems: totalFilterList,
        chipsList: chipsList,
        selectedFilterCount: selectedFilterCount,
        searchFilterModel: filterModel,
        searchText: linkedLoanRequestEntity.searchText,
        status: status));
  }

  FutureOr<void> _onExecutiveCallTapEvent(
      OnExecutiveCallTapEvent event, Emitter<LinkedLoanState> emit) async {
    var parsedUrl = Uri.parse(kPhoneCallAction + event.contactNumber);
    if (await canLaunchUrl(parsedUrl)) {
      await launchUrl(parsedUrl);
    }
  }

  FutureOr<void> _onSearchBarSearchIconTapEvent(
      SearchBarSearchIconTapEvent event, Emitter<LinkedLoanState> emit) async {
    linkedLoanRequestEntity.pageNumber = 1;
    linkedLoanRequestEntity.searchText = event.searchText?.toUpperCase();
    linkedLoanRequestEntity.executiveSapCode = null;
    linkedLoanRequestEntity.contactStatus = null;
    linkedLoanRequestEntity.businessLine = null;

    _resetLinkedLoanEntity();

    emit(state.copyWith(status: LinkedLoanStatus.filterAndSearchLoading));

    await _fetchLinkedLoanAccounts(emit, isSearch: true);
    _updateFilterAndLinkedLoansData(emit, LinkedLoanStatus.success);
  }

  FutureOr<void> _getLatLong(
      GetLatLongEvent event, Emitter<LinkedLoanState> emit) async {
    emit(state.copyWith(status: LinkedLoanStatus.latLongLoading));
    final Result<dynamic> result =
        await latLongRepository.fetchLatLong(address: event.address);
    if (result is Success<dynamic> && result.data is LocationData) {
      emit(state.copyWith(
          status: LinkedLoanStatus.latLongSuccess,
          latitude: result.data.lat,
          longitude: result.data.lng));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: LinkedLoanStatus.latLongFailure,
          errorMessage: result.errorMessage));
    }
  }

  void updateContactIndex() {
    List<ContactNumberEntity>? primaryContactList = linkedLoanDataEntity
        ?.contactNumberList
        ?.where((element) =>
            element.type?.toLowerCase() == kPrimaryNumber.toLowerCase())
        .toList();

    List<ContactNumberEntity>? alternateContactList = linkedLoanDataEntity
        ?.contactNumberList
        ?.where((element) =>
            element.type?.toLowerCase() == kAlternateNumber.toLowerCase())
        .toList();
    linkedLoanDataEntity?.contactNumberList?.forEach((element) {
      if (element.type?.toLowerCase() == kPrimaryNumber.toLowerCase()) {
        element.contactIndex = (primaryContactList?.indexOf(element) ?? 0) + 1;
        if ((primaryContactList?.length ?? 0) == 1) {
          element.contactIndex = 0;
        }
      } else {
        element.contactIndex =
            (alternateContactList?.indexOf(element) ?? 0) + 1;
        if ((alternateContactList?.length ?? 0) == 1) {
          element.contactIndex = 0;
        }
      }
    });
  }

  void updateAddressIndex() {
    List<ContactAddressEntity>? primaryAddressList = linkedLoanDataEntity
        ?.contactAddressList
        ?.where((element) =>
            element.type?.toLowerCase() == kPermanentAddressType.toLowerCase())
        .toList();
    List<ContactAddressEntity>? currentAddressList = linkedLoanDataEntity
        ?.contactAddressList
        ?.where((element) =>
            element.type?.toLowerCase() == kCurrentAddressType.toLowerCase())
        .toList();

    List<ContactAddressEntity>? alternateAddressList = linkedLoanDataEntity
        ?.contactAddressList
        ?.where((element) =>
            element.type?.toLowerCase() == kOfficeAddressType.toLowerCase())
        .toList();

    linkedLoanDataEntity?.contactAddressList?.forEach((element) {
      if (element.type?.toLowerCase() == kPermanentAddressType.toLowerCase()) {
        element.addressIndex = (primaryAddressList?.indexOf(element) ?? 0) + 1;
        if ((primaryAddressList?.length ?? 0) == 1) {
          element.addressIndex = 0;
        }
      } else if (element.type?.toLowerCase() ==
          kCurrentAddressType.toLowerCase()) {
        element.addressIndex = (currentAddressList?.indexOf(element) ?? 0) + 1;
        if ((currentAddressList?.length ?? 0) == 1) {
          element.addressIndex = 0;
        }
      } else {
        element.addressIndex =
            (alternateAddressList?.indexOf(element) ?? 0) + 1;
        if ((alternateAddressList?.length ?? 0) == 1) {
          element.addressIndex = 0;
        }
      }
    });
  }
}
