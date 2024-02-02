import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/components/search_widget.dart";
import "../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "../../../../widgets/offline_widget.dart";
import "../../../account_filter/domain/entities/category_entity.dart";
import "../../allocated_accounts_constants.dart";
import "../bloc/allocated_accounts_bloc.dart";
import "allocated_accounts_actions.dart";
import "components/account_count_widget.dart";
import "components/allocated_account_list_widget.dart";
import "components/chip_filter_widget.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

class AllocatedAccountsPage extends StatelessWidget {
  const AllocatedAccountsPage(
      {this.allocatedAccountsActions,
      this.hpaNumbers = "",
      this.isNavigatedFromHome = false});
  final AllocatedAccountsActions? allocatedAccountsActions;
  final String hpaNumbers;
  final bool isNavigatedFromHome;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AllocatedAccountsBloc(),
        child: AllocatedAccountsView(
            allocatedAccountsActions: allocatedAccountsActions,
            hpaNumbers: hpaNumbers,
            isNavigatedFromHome: isNavigatedFromHome),
      ),
    );
  }
}

class AllocatedAccountsView extends StatefulWidget {
  AllocatedAccountsView(
      {this.allocatedAccountsActions,
      this.hpaNumbers = "",
      this.isNavigatedFromHome = false});
  final AllocatedAccountsActions? allocatedAccountsActions;
  final String hpaNumbers;
  final bool isNavigatedFromHome;
  @override
  State<AllocatedAccountsView> createState() => _AllocatedAccountsViewState();
}

class _AllocatedAccountsViewState extends State<AllocatedAccountsView> {
  final ScrollController _scrollController = ScrollController();
  TimerService? timerService;

  @override
  void initState() {
    super.initState();
    context
        .read<AllocatedAccountsBloc>()
        .add(GetAllocatedAccountsEvent(hpaNumbers: widget.hpaNumbers));
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context
          .read<AllocatedAccountsBloc>()
          .add(LoadMoreAllocatedAccountsEvent());
    }
  }

  void selectedFilterClosure(SubCategoryEntity selectedCategory) {
    SubCategoryEntity selectedChip = selectedCategory;
    context
        .read<AllocatedAccountsBloc>()
        .add(UpdateSelectedCollectionChipEvent(selectedChip));
  }

  void onCloseFilter() {
    context.read<AllocatedAccountsBloc>().add(FilterRefreshEvent());
  }

  void applyFiltersClosure(List<CategoryEntity> selectedFilterList) {
    context
        .read<AllocatedAccountsBloc>()
        .add(UpdateDataOnApplyFilterEvent(selectedFilterList));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AllocatedAccountsBloc,
        AllocatedAccountsWithFilterDataState>(listener: (context, state) {
      if (state.status == AllocatedAccountsStatus.failure) {
        context.showSnackBarView(
            state.message ?? context.collectionCommonLocalization.failureText);
      } else if (state.status == AllocatedAccountsStatus.noDataFound) {
        context.showSnackBarView(state.message.toString());
      }
    }, builder: (context, state) {
      if (state.status == AllocatedAccountsStatus.initial ||
          state.status == AllocatedAccountsStatus.loading) {
        return const CustomLoadingIndicator();
      } else if (state.status == AllocatedAccountsStatus.failure) {
        return const SizedBox();
      } else {
        return Scaffold(
          //TODO Use Theme.of(context).Theme.colors
          backgroundColor: context.getColor(AppColor.primary_background_white),
          appBar: AppBarFullScreenWidget(
            titleWidget: state.isSearched
                ? SearchWidget(
                    searchTextMaxLength:
                        AllocatedAccountsConstants.kMaxLength15,
                    searchFieldHintText: context
                        .collectionCommonLocalization.searchFieldHintTextText,
                    searchRegXText: AllocatedAccountsConstants.kSearchRegXText,
                    onClickSearchIcon: (searchText) {
                      context
                          .read<AllocatedAccountsBloc>()
                          .add(OnSearchIconTapEvent(searchText: searchText));
                    },
                  )
                : AccountCountWidget(casesCount: state.totalAllocatedAccounts),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              state.isSearched
                  ? IgnorePointer()
                  : IconButton(
                      key: AllocatedAccountsWidgetKeys.mainSearchKey,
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
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.collectionCommonLocalization.raiseATicketText,
                    context.allocatedAccountLocalization.addContactNumberText,
                    context.allocatedAccountLocalization.addAddressText
                  ],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        {
                          widget.allocatedAccountsActions
                              ?.onHelpDeskKebabMenuTap();
                        }
                    }
                  }),
            ],
            leadingIcon: IconButton(
              icon: Icon(
                key: AllocatedAccountsWidgetKeys.searchResultBackKey,
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: AllocatedAccountsConstants.kBackButtonLabel,
              ),
              onPressed: () {
                if (state.isSearched) {
                  context
                      .read<AllocatedAccountsBloc>()
                      .add(GetAllocatedAccountsEvent());
                } else {
                  if (widget.isNavigatedFromHome) {
                    context
                        .read<CollectionDashboardBloc>()
                        .add(FetchNotificationEvent());
                  }
                  //Handle Back and reload list
                  widget.allocatedAccountsActions?.onBackTap(context);
                }
              },
            ),
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  FutureBuilder<bool>(
                    future: getNetworkStatus(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting ||
                          snapshot.hasError) {
                        return const SizedBox();
                      } else {
                        return snapshot.requireData
                            ? const SizedBox()
                            : OfflineWidget(localStorage: Storage.localManager);
                      }
                    },
                  ),
                  Visibility(
                    visible: !state.isSearched,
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
                          selectedFilterClosure,
                          applyFiltersClosure,
                          onCloseFilter),
                    ),
                  ),
                  Visibility(
                      visible:
                          state.isSearched && state.listAccounts.isNotEmpty,
                      child: Padding(
                        key: AllocatedAccountsWidgetKeys.searchResultKey,
                        padding: EdgeInsets.only(
                            top: Constants.kPadding20,
                            // left: Constants.kPadding10,
                            bottom: Constants.kPadding10),
                        child: Text.rich(
                          TextSpan(
                            text:
                                "${state.totalAllocatedAccounts} ${context.collectionCommonLocalization.allocatedAccountSearchResultText1Text} ",
                            style: Theme.of(context).textTheme.bodyLarge,
                            children: <InlineSpan>[
                              TextSpan(
                                text:
                                    "${context.collectionCommonLocalization.allocatedAccountSearchResultText2Text} ${state.searchText}",
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.left,
                        ),
                      )),
                  (state.status == AllocatedAccountsStatus.filterSearchLoading)
                      ? Expanded(child: const CustomLoadingIndicator())
                      : (state.listAccounts.isNotEmpty)
                          ? Expanded(
                              child: AllocatedAccountsListWidget(
                                listAccounts: state.listAccounts,
                                scrollController: _scrollController,
                                loadMore: state.loadMore,
                                allocatedAccountsActions:
                                    widget.allocatedAccountsActions,
                              ),
                            )
                          : (state.status ==
                                  AllocatedAccountsStatus.searchStarted)
                              ? IgnorePointer()
                              : Expanded(
                                  child: NoDataFoundWidget(
                                    searchText: state.searchText,
                                  ),
                                ),
                  Visibility(
                    visible: state.loadMore,
                    child: Container(
                      height: 48,
                      padding: EdgeInsets.only(bottom: 8),
                      child: CustomLoadingIndicator(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }
    });
  }

  Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
