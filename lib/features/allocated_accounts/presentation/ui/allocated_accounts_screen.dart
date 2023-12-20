import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/components/contact_list_bottom_sheet.dart";
import '../../../../core/components/transperent_loader_widget.dart';
import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/components/search_widget.dart";
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import '../../../../core/entity/contact_number_entity.dart';
import "../../../../core/constants/app_route.dart";
import "../../../account_filter/domain/entities/category_entity.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../allocated_accounts_constants.dart";
import "../../domain/entities/allocated_account_entity.dart";
import "../bloc/allocated_accounts_bloc.dart";
import "components/allocated_account_card.dart";
import "components/chip_filter_widget.dart";
import "../../../widgets/offline_widget.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";

class AllocatedAccountsPage extends StatelessWidget {
  const AllocatedAccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AllocatedAccountsBloc(),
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
    context.read<AllocatedAccountsBloc>().add(GetAllocatedAccountsEvent());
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
      searchTextMaxLength: AllocatedAccountsConstants.kMaxLength15,
      searchFieldHintText: AllocatedAccountsConstants.kSearchFieldHintText,
      searchRegXText: AllocatedAccountsConstants.kSearchRegXText,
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
      if (state.status == AllocatedAccountsStatus.failure ||
          state.status == AllocatedAccountsStatus.callFailure) {
        context.showSnackBarView(
            state.onlineCallResponseModel?.messages?.first ?? kFailedText);
      }
      if (state.status == AllocatedAccountsStatus.noDataFound ||
          state.status == AllocatedAccountsStatus.callApiSuccess) {
        context.showSnackBarView(state.message.toString());
      }
      if (state.status == AllocatedAccountsStatus.contactListBottomSheet) {
        showContactListBottomSheet(context, state.contactNumberListEntity);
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
                ? showSearchWidget()
                : allocatedAccountsCountWidget(state.totalAllocatedAccounts),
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
              PopupMenuButton(
                itemBuilder: (context) {
                  return [
                    PopupMenuItem<int>(
                      value: 0,
                      child: Text(kRaise_a_Ticket),
                    ),
                    PopupMenuItem<int>(
                      value: 1,
                      child: Text(kAddContactNumber),
                    ),
                    PopupMenuItem<int>(
                      value: 2,
                      child: Text(kAdd_Address),
                    ),
                  ];
                },
                onSelected: (value) {
                  switch(value){
                    case 0: {
                      Navigator.push(context,MaterialPageRoute(builder: (context) => const RaiseATicketScreen()));
                    }
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                  child: Icon(
                    FOSIcons.kebab_menu,
                    size: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: "menuIcon",
                  ),
                ),
              ),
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
                  //Handle Back and reload list
                  Navigator.pop(context);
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
                                "${state.totalAllocatedAccounts} ${AllocatedAccountsConstants.AllocatedAccountSearchResultText1} ",
                            style: Theme.of(context).textTheme.bodyLarge,
                            children: <InlineSpan>[
                              TextSpan(
                                text:
                                    "${AllocatedAccountsConstants.AllocatedAccountSearchResultText2} ${state.searchText}",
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
                                  loadMore: state.loadMore),
                            )
                          : (state.status ==
                                  AllocatedAccountsStatus.searchStarted)
                              ? IgnorePointer()
                              : Expanded(
                                  child: NoDataFoundWidget(
                                    searchText: state.searchText,
                                  ),
                                ),
                ],
              ),
              Visibility(
                visible:
                    state.status == AllocatedAccountsStatus.callFunctionLoading,
                child: TransparentLoaderWidget(),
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

  void showContactListBottomSheet(BuildContext allocatedScreenContext,
      List<ContactNumberEntity> contactNumberListEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      context: allocatedScreenContext,
      builder: (context) {
        return ContactListBottomSheet(
          contactNumberListEntity: contactNumberListEntity,
          onCallButtonTap: (selectContact) {
            allocatedScreenContext.read<AllocatedAccountsBloc>().add(
                OnlineOfflineContactsCallEvent(
                    selectedContactNumber: selectContact.toString()));
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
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
    return ListView.builder(
      shrinkWrap: true,
      controller: scrollController,
      itemCount: listAccounts.length,
      padding: EdgeInsets.only(bottom: 24),
      itemBuilder: (BuildContext context, int index) {
        if (index < listAccounts.length) {
          return AllocatedAccountCard(
            accountName: listAccounts[index].accountName,
            loanAccountNumber: listAccounts[index].loanAccountNumber,
            amount: listAccounts[index].amount,
            currentDemand: listAccounts[index].currentDemand,
            riskType: listAccounts[index].riskType,
            dDate: listAccounts[index].dDate,
            ccReferred: listAccounts[index].ccReferred,
            openingDPD: listAccounts[index].openingDPD,
            currentDPD: listAccounts[index].currentDPD,
            lastEmiDate: listAccounts[index].lastEmiDate,
            caseType: listAccounts[index].caseType!,
            riskRatingText: listAccounts[index].riskRatingText,
            riskRatingColor: listAccounts[index].riskRatingColor!,
            onTapCard: () {
              collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
                  settings: RouteSettings(name: AppRouteNames.accountDetails),
                  builder: (context) {
                    return AccountDetailsScreen(
                      hpaNumber: listAccounts[index].loanAccountNumber,
                      contactNumbers:
                          listAccounts[index].contactNumberList ?? [],
                    );
                  }));
            },
            onCallIconTap: () {
              if (listAccounts[index].contactNumberList != null) {
                context.read<AllocatedAccountsBloc>().add(DecideOnlineCallEvent(
                    contactNumberEntity:
                        listAccounts[index].contactNumberList!));
              }
            },
          );
        } else if (loadMore) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
          return IgnorePointer(); // Placeholder at the end
        }
      },
    );
  }
}
