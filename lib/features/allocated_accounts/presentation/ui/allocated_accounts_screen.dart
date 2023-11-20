import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../account_filter/domain/entities/category_entity.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";
import "../../allocated_accounts_constants.dart";
import "../../domain/entities/allocated_account_entity.dart";
import "../../domain/entities/allocated_account_request_entity.dart";
import "../../domain/entities/filter_category_entity.dart";
import "../../domain/entities/search_filter_entity.dart";
import "../bloc/allocated_accounts_bloc.dart";
import "components/allocated_account_card.dart";
import "components/chip_filter_widget.dart";
import "components/search_filter_widget.dart";
import "components/search_widget.dart";
import "../../../widgets/offline_widget.dart";
import "package:intl/intl.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";

class AllocatedAccountsPage extends StatelessWidget {
  const AllocatedAccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) =>
            AllocatedAccountsBloc()..add(GetAllocatedAccountsEvent()),
        child: const AllocatedAccountsView(),
      ),
    );
  }
}

class AllocatedAccountsView extends StatefulWidget {
  const AllocatedAccountsView({super.key});

  @override
  State<AllocatedAccountsView> createState() => _AllocatedAccountsViewState();
}

class _AllocatedAccountsViewState extends State<AllocatedAccountsView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<AllocatedAccountsBloc>().add(GetAllocatedAccountsEvent());
    }
  }

  Widget allocatedAccountsCountWidget(
      [int? casesCount = AllocatedAccountsConstants.kDefaultCaseValue]) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AllocatedAccountsConstants.kAllocatedAccounts,
          style: AppFonts.georamaMedium16,
        ),
        casesCount != AllocatedAccountsConstants.kDefaultCaseValue
            ? Text(
                "$casesCount ${AllocatedAccountsConstants.kCases}",
                style: AppFonts.georamaRegular14,
              )
            : const SizedBox()
      ],
    );
  }

  Widget showSearchWidget() {
    return SearchWidget(
      onClickSearchIcon: (searchText) {
        context
            .read<AllocatedAccountsBloc>()
            .add(OnSearchIconTapEvent(searchText: searchText));
      },
    );
  }

  void selectedFilterClosure(SubCategoryEntity selectedCategory) {
    SubCategoryEntity selectedChip = selectedCategory;
    context
        .read<AllocatedAccountsBloc>()
        .add(UpdateSelectedCollectionChipEvent(selectedChip));

  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AllocatedAccountsBloc, AllocatedAccountsWithFilterDataState>(
        listener: (context, state) {
      if (state.status == AllocatedAccountsStatus.failure) {
        context.showSnackBarView("Error");
      }
    }, builder: (context, state) {
      if(state.status == AllocatedAccountsStatus.initial || state.status == AllocatedAccountsStatus.loading ) {
        return Center(child: CircularProgressIndicator());
      }else if (state.status == AllocatedAccountsStatus.failure) {
       return  const SizedBox();
      }else if (state.status == AllocatedAccountsStatus.success) {
        return Scaffold(
          //TODO Use Theme.of(context).Theme.colors
          backgroundColor: context.getColor(AppColor.primary_background_white),
          appBar: AppBarFullScreenWidget(
            titleWidget: state.isSearched
                ? showSearchWidget()
                : allocatedAccountsCountWidget(state.totalAllocatedAccounts),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              //TODO Check isSearched condition
              state.isSearched
                  ? IgnorePointer()
                  : IconButton(
                      icon: Icon(
                        FOSIcons.search_icon,
                        size: Constants.kSize16,
                        color: context.getColor(AppColor.primary_dark_grey),
                        semanticLabel:
                            AllocatedAccountsConstants.kSearchIconLabel,
                      ),
                      onPressed: () {
                        context.read<AllocatedAccountsBloc>().add(
                            const OnSearchWidgetTapEvent(
                                isSearchWidgetEnabled: true));
                      },
                    ),
              IconButton(
                icon: Icon(
                  FOSIcons.kebab_menu,
                  size: Constants.kSize16,
                  color: context.getColor(AppColor.primary_dark_grey),
                  semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
                ),
                onPressed: () {},
              ),
            ],
            leadingIcon: IconButton(
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: AllocatedAccountsConstants.kBackButtonLabel,
              ),
              onPressed: () {
                //TODO Handle states
                if (state.isSearched) {
                  context.read<AllocatedAccountsBloc>().add(
                      const OnSearchWidgetTapEvent(
                          isSearchWidgetEnabled: false));
                } else {
                  //Handle Back and reload list

                  Navigator.pop(context);
                }
              },
            ),
          ),
          body: Column(
            children: [
              FutureBuilder<bool>(
                future: getNetworkStatus(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SizedBox();
                  } else if (snapshot.hasError) {
                    return const SizedBox();
                  } else {
                    return snapshot.requireData
                        ? const SizedBox()
                        : OfflineWidget(localStorage: Storage.localManager);
                  }
                },
              ),
              Visibility(visible: !state.isSearched,
                child: Padding(
                  padding: EdgeInsets.only(
                      top: Constants.kPadding20,
                      left: Constants.kPadding10,
                      bottom: Constants.kPadding10),
                  child: ChipFilterWidget(
                      state.filterListWithSelectedItems,
                      state.collectionStatusList,
                      state.selectedFilterCount,
                      state.searchFilterModel!,
                      selectedFilterClosure),
                ),
              ),
              Visibility(visible: state.isSearched && state.listAccounts.isNotEmpty,child: Text.rich(
                TextSpan(
                  text: "1",
                  style:
                  Theme.of(context).textTheme.bodyLarge,
                  children: <InlineSpan>[
                    TextSpan(
                      text:"result found",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge,
                    ),

                  ],
                ),
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              )),
              (state.listAccounts.isNotEmpty)
                  ? AllocatedAccountsListWidget(
                      listAccounts: state.listAccounts,
                      scrollController: _scrollController,
                      loadMore: state.loadMore)
                  : _NoDataFoundWidget(
                      searchText: state.searchText,
                    ),
            ],
          ),
        );
      }
      return IgnorePointer();

    });
  }
  Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }

  @override
  void dispose() {
    _scrollController?.dispose();
    super.dispose();
  }
}

class AllocatedAccountsListWidget extends StatelessWidget {
  final List<AllocatedAccountEntity> listAccounts;
  final ScrollController scrollController;
  final bool loadMore;

  const AllocatedAccountsListWidget(
      {super.key,
      required this.listAccounts,
      required this.scrollController,
      required this.loadMore});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        controller: scrollController,
        itemCount:
            listAccounts.length + AllocatedAccountsConstants.kDefaultValueOne,
        itemBuilder: (BuildContext context, int index) {
          if (index < listAccounts.length) {
            return AllocatedAccountCard(
              accountListingEntity: listAccounts[index],
              onTapCard: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return AccountDetailsScreen(
                      hpaNumber: listAccounts[index].loanAccountNumber);
                }));
              },
            );
          } else if (loadMore) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return Container(); // Placeholder at the end
          }
        },
      ),
    );
  }
}

class _NoDataFoundWidget extends StatelessWidget {
  final String? searchText;
  const _NoDataFoundWidget({this.searchText});

  @override
  Widget build(BuildContext context) {
    final noRecFoundMsg = (searchText != null && searchText!.isNotEmpty)
        ? "${AllocatedAccountsConstants.kNoResultFound} $searchText"
        : "${AllocatedAccountsConstants.kNoRecordFound}";
    return Expanded(
      child: Center(
        child: Text(
          noRecFoundMsg,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}

class FilterWidget extends StatelessWidget {
  final List<CategoryEntity> filterList;

  const FilterWidget(this.filterList, {super.key});

  @override
  Widget build(BuildContext context) {
    FilterCategoryEntity listItemSort = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kSortBy,
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
      categoryName: AllocatedAccountsConstants.kFilter,
      filterCategoryType: FilterCategoryType.filter,
    );

    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);
    // filterModel.listFilterCategories = filterList;
    return SearchFilterWidget(
      searchFilterModel: filterModel,
      itemSelection: onFilterItemSelected,
      filterList: filterList,
      selectedFilterClosure: (value) {
        AllocatedAccountsBloc bloc =
            BlocProvider.of<AllocatedAccountsBloc>(context);

        var mapFilter = <String, String?>{};
        for (var element in value) {
          element.subCategories?.forEach((element) {
            element.isApplied = element.isOptionSelected;
          });
          final List<String>? subCategory = element.subCategories
              ?.where((element) => element.isApplied)
              .toList()
              .map((e) => e.name)
              .toList();
          if (subCategory?.isNotEmpty ?? false) {
            var options = subCategory?.join(", ");
            mapFilter[element.type] = options;
          } else {
            mapFilter[element.type] = null;
          }
        }

        bloc.add(ResetAllocatedAccountListEvent());
        bloc.add(GetAllocatedAccountsEvent(
            accountListingReqModel: AllocatedAccountsReqEntity(
                pageNumber: AllocatedAccountsConstants.kDefaultValueOne,
                pageSize: AllocatedAccountsConstants.kPageSize,
                filterSortAttributes: mapFilter,
                sortOrder: "asc")));
      },
    );
  }

  void onFilterItemSelected(FilterCategoryEntity filterCategory) {}

  String? getLastSyncDate() {
    DateTime? lastSyncDate = Storage.localManager
        .getItem(key: LocalStorageKey.lastAllocAccSyncDate) as DateTime?;
    if (lastSyncDate != null) {
      return DateFormat("dd MMM yyyy").format(lastSyncDate);
    } else {
      return null;
    }
  }
}
