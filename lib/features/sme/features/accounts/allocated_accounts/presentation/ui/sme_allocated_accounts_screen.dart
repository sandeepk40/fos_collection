import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

import "../../../../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../../../core/components/no_data_found_widget.dart";
import "../../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../../core/utils/timer_service.dart";
import "../../../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../../../accounts/allocated_accounts/presentation/ui/components/account_count_widget.dart";

import "../../../../../../accounts/allocated_accounts/presentation/ui/components/customer_search_drop_down_widget.dart";
import "../../../../../../common/account_search/bloc/accounts_search_bloc.dart";
import "../../../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../../../widgets/offline_widget.dart";
import "../bloc/sme_allocated_accounts_bloc.dart";
import "components/sme_allocated_account_list_widget.dart";
import "sme_allocated_accounts_actions.dart";

class SmeAllocatedAccountsPage extends StatelessWidget {
  const SmeAllocatedAccountsPage(
      {this.allocatedAccountsActions,
      this.hpaNumbers = "",
      this.isNavigatedFromHome = false});

  final SmeAllocatedAccountsActions? allocatedAccountsActions;
  final String hpaNumbers;
  final bool isNavigatedFromHome;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => SmeAllocatedAccountsBloc()),
          BlocProvider(create: (context) => CloudTelephonyBloc()),
          BlocProvider(create: (context) => AccountsSearchBloc()),
        ],
        child: SmeAllocatedAccountsView(
            allocatedAccountsActions: allocatedAccountsActions,
            hpaNumbers: hpaNumbers,
            isNavigatedFromHome: isNavigatedFromHome),
      ),
    );
  }
}

class SmeAllocatedAccountsView extends StatefulWidget {
  SmeAllocatedAccountsView(
      {this.allocatedAccountsActions,
      this.hpaNumbers = "",
      this.isNavigatedFromHome = false});

  final SmeAllocatedAccountsActions? allocatedAccountsActions;
  final String hpaNumbers;
  final bool isNavigatedFromHome;

  @override
  State<SmeAllocatedAccountsView> createState() =>
      _SmeAllocatedAccountsViewState();
}

class _SmeAllocatedAccountsViewState extends State<SmeAllocatedAccountsView> {
  late ScrollController _scrollController;
  TimerService? timerService;
  String searchText = "";

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    context
        .read<SmeAllocatedAccountsBloc>()
        .add(GetAllocatedAccountsEvent(hpaNumbers: widget.hpaNumbers));
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context
          .read<SmeAllocatedAccountsBloc>()
          .add(LoadMoreAllocatedAccountsEvent());
    }
  }

  // Note:- Call functionality Start
  void showContactListBottomSheet(BuildContext buildContext,
      List<ContactNumberEntity> contactNumberListEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      context: buildContext,
      builder: (context) {
        return ContactListBottomSheet(
          contactNumberListEntity: contactNumberListEntity,
          onCallButtonTap: (selectContact) {
            buildContext.read<CloudTelephonyBloc>().add(
                OnlineOfflineContactsCallEvent(
                    selectedContactNumber: selectContact.toString()));
          },
        );
      },
    );
  }

  void _timerCallBack({required BuildContext buildContext, String? callerId}) {
    buildContext
        .read<CloudTelephonyBloc>()
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
  }

  void _showCallInProgress(String message, BuildContext context) {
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

  // void _showLoader(BuildContext context) {
  //   showDialog(
  //       useRootNavigator: false,
  //       context: context,
  //       barrierDismissible: false,
  //       builder: (BuildContext context) {
  //         return Center(
  //           child: ImageViewWidget(
  //             asset: AppAsset.circular_loader,
  //             height: Constants.kSize60,
  //             width: Constants.kSize60,
  //           ),
  //         );
  //       });
  // }

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }

  // Note:- Call functionality End

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        // BlocListener<SmeAllocatedAccountsBloc,
        //     SmeAllocatedAccountsWithSearchState>(listener: (context, state) {
        //   if (state.status == AllocatedAccountsStatus.linkedloanLoading) {
        //     _showLoader(context);
        //   }
        //   if (state.status == AllocatedAccountsStatus.linkedloanCloseLoading) {
        //     Navigator.pop(context);
        //   }
        //   if (state.status == AllocatedAccountsStatus.linkedLoan) {
        //     Navigator.pop(context);
        //     collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        //         settings: RouteSettings(name: AppRouteNames.linkedLoanScreen),
        //         builder: (context) {
        //           return LinkedLoanScreen(
        //               accountDetailsEntity:
        //                   state.accountDetailsEntity ?? AccountDetailsEntity());
        //         }));
        //   }
        // }),
        BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
          listener: (context, state) {
            if (state.status ==
                CloudTelephonyStateStatus.contactListBottomSheet) {
              showContactListBottomSheet(
                  context, state.contactNumberListEntity);
            } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
              context.showSnackBarView(state.message.toString());
            } else if (state.status == CloudTelephonyStateStatus.callStarted) {
              if (timerService == null) {
                timerService = TimerService();
              }
              _showCallInProgress(
                  context.allocatedAccountLocalization.callInProgressText,
                  context);
              timerService?.startTimer(
                  () => _timerCallBack(
                      buildContext: context, callerId: state.callId),
                  AllocatedAccountsConstants.kFrequencyForPeriodicCall);
            } else if (state.status ==
                CloudTelephonyStateStatus.callInProgress) {
            } else if (state.status ==
                CloudTelephonyStateStatus.callNotConnected) {
              _stopTimer();
              Navigator.pop(context);
              context.showSnackBarView(state.message.toString());
            } else if (state.status ==
                CloudTelephonyStateStatus.callCompleted) {
              _stopTimer();
              Navigator.pop(context);
              widget.allocatedAccountsActions
                  ?.navigateToRecordPTP(state.hpaNumber ?? "");
            } else if (state.status ==
                CloudTelephonyStateStatus.callStatusFailure) {
              _stopTimer();
              Navigator.pop(context);
              if (state.hasMultipleContactNumbers ?? false) {
                showContactListBottomSheet(
                    context, state.contactNumberListEntity);
              } else {
                widget.allocatedAccountsActions
                    ?.navigateToRecordPTP(state.hpaNumber ?? "");
              }
            }
          },
        ),
      ],
      child: BlocBuilder<SmeAllocatedAccountsBloc,
          SmeAllocatedAccountsWithSearchState>(
        builder: (BuildContext context, state) {
          if (state.status == AllocatedAccountsStatus.initial ||
              state.status == AllocatedAccountsStatus.loading) {
            return const CustomLoadingIndicator();
          } else if (state.status == AllocatedAccountsStatus.failure) {
            return const SizedBox();
          } else {
            return Scaffold(
              backgroundColor:
                  context.getColor(AppColor.primary_background_white),
              appBar: AppBarFullScreenWidget(
                titleWidget: state.isSearched
                    ? CustomerSearchDropDownWidget(
                        searchTextMaxLength:
                            AllocatedAccountsConstants.kMaxLength15,
                        searchFieldHintText: context
                            .collectionCommonLocalization
                            .localSearchFieldHintText,
                        searchRegXText:
                            AllocatedAccountsConstants.kSearchRegXText,
                        initialList: state.listAccounts,
                        onChange: (value) {
                          searchText = value;
                          // context
                          //     .read<AccountsSearchBloc>()
                          //     .add(OnSearchTypeEvent(searchText: value));
                        },
                        onSelect: (allocatedAccountEntity) {
                          context.read<SmeAllocatedAccountsBloc>().add(
                              OnSearchIconTapEvent(
                                  searchText: allocatedAccountEntity
                                      .loanAccountNumber));
                        },
                        onClickSearchIcon: (value) {
                          searchText = value ?? "";
                          context
                              .read<SmeAllocatedAccountsBloc>()
                              .add(OnSearchIconTapEvent(searchText: value));
                        })
                    : AccountCountWidget(
                        casesCount: state.totalAllocatedAccounts),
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
                            context.read<SmeAllocatedAccountsBloc>().add(
                                const OnSearchWidgetTapEvent(
                                    isSearchWidgetEnabled: true));
                          },
                        ),
                  kebabMenuButton(
                      key: GlobalKey(),
                      popList: [
                        context.collectionCommonLocalization.raiseATicketText,
                      ],
                      onItemSelected: (onItemSelected) {
                        switch (onItemSelected) {
                          case 0:
                            {
                              widget.allocatedAccountsActions
                                  ?.onHelpDeskKebabMenuTap();
                              break;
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
                          .read<SmeAllocatedAccountsBloc>()
                          .add(GetAllocatedAccountsEvent());
                    } else {
                      // if (widget.isNavigatedFromHome) {
                      //   context
                      //       .read<SmeHomeBloc>()
                      //       .add(FetchNotificationEvent());
                      // }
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
                          if (snapshot.connectionState ==
                                  ConnectionState.waiting ||
                              snapshot.hasError) {
                            return const SizedBox();
                          } else {
                            return snapshot.requireData
                                ? const SizedBox()
                                : OfflineWidget(
                                    localStorage: Storage.localManager);
                          }
                        },
                      ),
                      // Visibility(
                      //   visible: !state.isSearched,
                      //   child: Padding(
                      //     padding: EdgeInsets.only(
                      //         top: Constants.kPadding20,
                      //         left: Constants.kPadding10,
                      //         bottom: Constants.kPadding10),
                      //     child: ChipFilterWidget(
                      //         state.filterListWithSelectedItems,
                      //         state.collectionStatusList,
                      //         state.selectedFilterCount,
                      //         state.searchFilterModel!,
                      //         selectedFilterClosure,
                      //         applyFiltersClosure,
                      //         onCloseFilter,
                      //         isSortByRequired: true),
                      //   ),
                      // ),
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
                                        "${context.collectionCommonLocalization.allocatedAccountSearchResultText2Text} $searchText",
                                    style:
                                        Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                              style: Theme.of(context).textTheme.bodySmall,
                              textAlign: TextAlign.left,
                            ),
                          )),
                      (state.status ==
                              AllocatedAccountsStatus.filterSearchLoading)
                          ? Expanded(child: const CustomLoadingIndicator())
                          : (state.listAccounts.isNotEmpty)
                              ? Expanded(
                                  child: SmeAllocatedAccountsListWidget(
                                    acceptanceAllocation: true,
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
                                        isHpaSearched: true,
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
        },
      ),
    );
  }

  Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isInternetAvailable();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
