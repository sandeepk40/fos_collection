import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:localization/localization.dart";
import "../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../core/components/transperent_loader_widget.dart";
import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/components/search_widget.dart";
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../account_filter/domain/entities/category_entity.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../allocated_accounts_constants.dart";
import "../bloc/allocated_accounts_bloc.dart";
import "allocated_accounts_actions.dart";
import "components/allocated_account_card.dart";
import "components/chip_filter_widget.dart";
import "../../../widgets/offline_widget.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

class AllocatedAccountsPage extends StatelessWidget {
  const AllocatedAccountsPage({this.allocatedAccountsActions});
  final AllocatedAccountsActions? allocatedAccountsActions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AllocatedAccountsBloc(),
        child: AllocatedAccountsView(
            allocatedAccountsActions: allocatedAccountsActions),
      ),
    );
  }
}

class AllocatedAccountsView extends StatefulWidget {
  AllocatedAccountsView({this.allocatedAccountsActions});
  final AllocatedAccountsActions? allocatedAccountsActions;
  @override
  State<AllocatedAccountsView> createState() => _AllocatedAccountsViewState();
}

class _AllocatedAccountsViewState extends State<AllocatedAccountsView> {
  final ScrollController _scrollController = ScrollController();
  late TimerService? timerService;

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

  void _naviagteToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return BlocProvider(
        create: (context) => RecordPtpBloc()
          ..add(GetAllocatedAccountEvent(hpaNumber: hpaNumber)),
        child: RecordPtpScreen(),
      );
    }));
  }

  void _showCallInProgress(String message) {
    showDialog(
      useRootNavigator: false,
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: message,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [],
              )),
        );
      },
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AllocatedAccountsBloc,
        AllocatedAccountsWithFilterDataState>(listener: (context, state) {
      if (state.status == AllocatedAccountsStatus.failure ||
          state.status == AllocatedAccountsStatus.callFailure) {
        context.showSnackBarView(state.message ?? kFailedText);
      } else if (state.status == AllocatedAccountsStatus.noDataFound) {
        context.showSnackBarView(state.message.toString());
      } else if (state.status ==
          AllocatedAccountsStatus.contactListBottomSheet) {
        showContactListBottomSheet(context, state.contactNumberListEntity);
      } else if (state.status == AllocatedAccountsStatus.callStarted) {
        if (timerService == null) {
          timerService = TimerService();
        }
        timerService?.startTimer(() => _timerCallBack(state.callId),
            AllocatedAccountsConstants.kFrequencyForPeriodicCall);
        _showCallInProgress(AllocatedAccountsConstants.kCallInProgress);
      } else if (state.status == AllocatedAccountsStatus.callInProgress) {
        timerService?.startTimer(() => _timerCallBack(state.callId),
            AllocatedAccountsConstants.kFrequencyForPeriodicCall);
        _showCallInProgress(AllocatedAccountsConstants.kCallInProgress);
      } else if (state.status == AllocatedAccountsStatus.callCompleted) {
        _stopTimer();
        Navigator.pop(context);
        _naviagteToRecordPTP(state.hpaNumber ?? "");
      } else if (state.status == AllocatedAccountsStatus.callStatusFailure) {
        _stopTimer();
        Navigator.pop(context);
        if (state.hasMultipleContactNumbers ?? false) {
          showContactListBottomSheet(context, state.contactNumberListEntity);
        } else {
          _naviagteToRecordPTP(state.hpaNumber ?? "");
        }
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
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [kRaiseATicket, kAddContactNumber, kAddAddress],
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

  void _timerCallBack(String? callerId) {
    context
        .read<AllocatedAccountsBloc>()
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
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
    //_stopTimer();
    _scrollController.dispose();
    super.dispose();
  }

  void _stopTimer() {
    //TODO: Check how to cancel timer
    debugPrint("timerService Allocated Account ${timerService}");
    //if (timerService != null) {
    timerService?.cancelTimer();
    // }
  }
}

class AllocatedAccountsListWidget extends StatelessWidget {
  final List<AllocatedAccountEntity> listAccounts;
  final ScrollController scrollController;
  final bool loadMore;
  final AllocatedAccountsActions? allocatedAccountsActions;

  const AllocatedAccountsListWidget(
      {super.key,
      required this.listAccounts,
      required this.scrollController,
      required this.loadMore,
      this.allocatedAccountsActions});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      controller: scrollController,
      itemCount: listAccounts.length,
      padding: EdgeInsets.only(bottom: 24),
      itemBuilder: (BuildContext context, int index) {
        return AllocatedAccountCard(
          accountName: listAccounts[index].accountName,
          loanAccountNumber: listAccounts[index].loanAccountNumber,
          amount: listAccounts[index].amount,
          currentDemand: CommonUtils.formatAmountWithCommas(
              listAccounts[index].currentDemand ?? 0),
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
            allocatedAccountsActions?.onCardTap(
                listAccounts[index].loanAccountNumber,
                listAccounts[index].contactNumberList);
          },
          onCallIconTap: () {
            if (listAccounts[index].contactNumberList != null) {
              context.read<AllocatedAccountsBloc>().add(DecideOnlineCallEvent(
                  contactNumberEntity: listAccounts[index].contactNumberList!,
                  hpaNumber: listAccounts[index].loanAccountNumber));
            }
          },
        );
      },
    );
  }
}
