import "dart:io";

import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:dls/widgets/filter_chip/chip_List_widget.dart";
import "package:dls/widgets/search_bar/search_bar_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/info_window_widget.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";
import "../../../account_details/presentation/ui/components/address_list_bottom_sheet.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "components/linked_loan_card_widget.dart";
import "../bloc/linked_loan_bloc.dart";
import "components/linked_loan_contact_bottom_sheet.dart";
import "components/linked_loan_header_widget.dart";
import "linked_loan_screen_actions.dart";

class LinkedLoanScreen extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  LinkedLoanScreenActions? linkedLoanScreenActions;
  late List<String> preSelectedCategories;
  late String preSelectedSearch;
  LinkedLoanScreen(
      {super.key,
      required this.accountDetailsEntity,
      List<String>? preSelectedCategories,
      String? preSelectedSearch,
      LinkedLoanScreenActions? linkedLoanScreenActions}) {
    this.preSelectedCategories = preSelectedCategories ?? [];
    this.linkedLoanScreenActions =
        linkedLoanScreenActions ?? LinkedLoanScreenActions();
    this.preSelectedSearch = preSelectedSearch ?? "";
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (context) => LinkedLoanBloc()
                ..add(LinkedLoanInitialEvent(
                  accountDetailsEntity,
                  preSelectedCategories,
                  preSelectedSearch,
                ))),
          BlocProvider(create: (context) => CloudTelephonyBloc()),
        ],
        child: LinkedLoanView(
          accountDetailsEntity: accountDetailsEntity,
          linkedLoanScreenActions: linkedLoanScreenActions,
        ),
      ),
    );
  }
}

class LinkedLoanView extends StatefulWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final LinkedLoanScreenActions? linkedLoanScreenActions;
  final List<String>? preSelectedCategories;
  final String? preSelectedSearch;
  LinkedLoanView({
    super.key,
    required this.accountDetailsEntity,
    this.linkedLoanScreenActions,
    this.preSelectedCategories,
    this.preSelectedSearch,
  });

  @override
  State<LinkedLoanView> createState() => _LinkedLoanViewState();
}

class _LinkedLoanViewState extends State<LinkedLoanView> {
  TimerService? timerService;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<LinkedLoanBloc>().add(LoadMoreLinkedLoansEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
      listener: (context, state) {
        if (state.status == CloudTelephonyStateStatus.contactListBottomSheet) {
          showContactListBottomSheet(context, state.contactNumberListEntity);
        } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
          context.showSnackBarView((state.message?.isNotEmpty ?? false)
              ? state.message.toString()
              : context
                  .collectionCommonLocalization.noContactDetailFoundMessage);
        } else if (state.status == CloudTelephonyStateStatus.callStarted) {
          if (timerService == null) {
            timerService = TimerService();
          }
          _showCallInProgress(
              context.allocatedAccountLocalization.callInProgressText, context);
          timerService?.startTimer(
              () =>
                  _timerCallBack(buildContext: context, callerId: state.callId),
              AllocatedAccountsConstants.kFrequencyForPeriodicCall);
        } else if (state.status == CloudTelephonyStateStatus.callNotConnected) {
          _stopTimer();
          Navigator.pop(context);
          context.showSnackBarView(state.message.toString());
        } else if (state.status == CloudTelephonyStateStatus.callCompleted) {
          _stopTimer();
          Navigator.pop(context);
          _navigateToRecordPTP(state.hpaNumber ?? "");
        } else if (state.status ==
            CloudTelephonyStateStatus.callStatusFailure) {
          _stopTimer();
          Navigator.pop(context);
          if (state.hasMultipleContactNumbers ?? false) {
            showContactListBottomSheet(context, state.contactNumberListEntity);
          } else {
            _navigateToRecordPTP(state.hpaNumber ?? "");
          }
        }
      },
      child: BlocConsumer<LinkedLoanBloc, LinkedLoanState>(
          listener: (context, state) {
        switch (state.status) {
          case LinkedLoanStatus.failure:
            CommonUtils.showSnackBar(state.errorMessage, context);
            break;
          case LinkedLoanStatus.latLongLoading:
            _showCallInProgress(
                context.allocatedAccountLocalization.loadingText, context);
            break;
          case LinkedLoanStatus.latLongSuccess:
            Navigator.pop(context);
            openMap(context, state.latitude ?? 0.0, state.longitude ?? 0.0);
            break;
          case LinkedLoanStatus.latLongFailure:
            Navigator.pop(context);
            Navigator.pop(context);
            context.showSnackBarView(state.errorMessage.toString());
            break;

          default:
            break;
        }
      }, builder: (context, state) {
        return (state.status == LinkedLoanStatus.loading)
            ? const CustomLoadingIndicator()
            : Scaffold(
                backgroundColor:
                    context.getColor(AppColor.primary_background_white),
                appBar: AppBarFullScreenWidget(
                  titleWidget: state.isSearched
                      ? _showSearchWidget(context)
                      : Text(
                          context.allocatedAccountLocalization
                              .linkedLoanDetailsLabelText,
                          style: AppFonts.georamaMedium16,
                        ),
                  centerTitle: false,
                  automaticallyImplyLeading: false,
                  trailingIcons: <Widget>[
                    state.isSearched
                        ? IgnorePointer()
                        : IconButton(
                            icon: Icon(
                              FOSIcons.search_icon,
                              size: Constants.kSize16,
                              color:
                                  context.getColor(AppColor.primary_dark_grey),
                              semanticLabel:
                                  AllocatedAccountsConstants.kSearchIconLabel,
                            ),
                            onPressed: () {
                              context.read<LinkedLoanBloc>().add(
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
                              collectionGlobalNavigatorKey.currentState
                                  ?.push(MaterialPageRoute(builder: (context) {
                                return RaiseATicketScreen();
                              }));
                          }
                        }),
                  ],
                  leadingIcon: IconButton(
                    icon: Icon(
                      FOSIcons.back_icon,
                      size: Constants.kSize16,
                      color: context.getColor(AppColor.primary_dark_grey),
                      semanticLabel:
                          AllocatedAccountsConstants.kBackButtonLabel,
                    ),
                    onPressed: () {
                      if (state.isSearched) {
                        context.read<LinkedLoanBloc>().add(FetchLinkedLoanEvent(
                            widget.accountDetailsEntity,
                            isBackFromSearch: true));
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                ),
                body: Column(
                  children: [
                    Visibility(
                        visible: state.isSearched &&
                            (state.linkedLoanDataEntity?.linkedLoans
                                    ?.isNotEmpty ??
                                false),
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: Constants.kPadding20,
                              bottom: Constants.kPadding10),
                          child: Text.rich(
                            TextSpan(
                              text:
                                  "${state.linkedLoanDataEntity?.linkedLoans?.length ?? 0} ${context.collectionCommonLocalization.allocatedAccountSearchResultText1Text} ",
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
                    Visibility(
                      visible: state.status != LinkedLoanStatus.searchStarted,
                      child: LinkedLoanHeaderWidget(
                        headerTitle: widget
                                .accountDetailsEntity.customerDetailsEntity
                                ?.name() ??
                            "",
                        headerSubTitle:
                            "${context.allocatedAccountLocalization.linkedLoanHeaderText} ${state.linkedLoanDataEntity?.totalNoOfAccounts ?? 0}",
                        onCallClick: () {
                          context.read<CloudTelephonyBloc>().add(
                              DecideOnlineCallForLinkedLoanEvent(
                                  contactNumberEntity: state
                                          .linkedLoanDataEntity
                                          ?.contactNumberList ??
                                      [],
                                  hpaNumber:
                                      widget.accountDetailsEntity.hpaNumber ??
                                          ""));
                        },
                        onLocationClick: () {
                          _showAddressListBottomSheet(
                              buildContext: context,
                              contactAddressList: state.linkedLoanDataEntity
                                      ?.contactAddressList ??
                                  []);
                        },
                      ),
                    ),
                    Visibility(
                      visible: !state.isSearched,
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: Constants.kPadding20,
                            left: Constants.kPadding10,
                            bottom: Constants.kPadding10),
                        child: ChipListWidget(
                            filterListWithSelectedItems:
                                state.filterListWithSelectedItems,
                            chipsList: state.chipsList,
                            selectedFilterCount: state.selectedFilterCount,
                            searchFilterModel: state.searchFilterModel,
                            onTapSelectChip: (selectedFilterClosure) {
                              getSelectedFilterClosure(
                                  context: context,
                                  selectedCategory: selectedFilterClosure);
                            },
                            updateSelectedFiltersClosure: (selectedFilterList) {
                              applyFiltersClosure(
                                  context: context,
                                  selectedFilterList: selectedFilterList);
                            },
                            onCloseFilter: () {
                              onCloseFilter(context);
                            }),
                      ),
                    ),
                    Expanded(
                      child: state.status !=
                                  LinkedLoanStatus.filterAndSearchLoading &&
                              state.status != LinkedLoanStatus.searchStarted &&
                              state.linkedLoanDataEntity != null &&
                              (state.linkedLoanDataEntity?.linkedLoans
                                      ?.isEmpty ??
                                  true)
                          ? NoDataFoundWidget(
                              isHpaSearched: true,
                              searchText: state.searchText,
                            )
                          : state.status ==
                                  LinkedLoanStatus.filterAndSearchLoading
                              ? CustomLoadingIndicator()
                              : Column(
                                  children: [
                                    Expanded(
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        controller: _scrollController,
                                        itemCount: state.linkedLoanDataEntity
                                                ?.linkedLoans?.length ??
                                            0,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          if (state.linkedLoanDataEntity
                                                  ?.linkedLoans?.isNotEmpty ??
                                              false) {
                                            return LinkedLoanCardWidget(
                                              linkedLoanItem: state
                                                  .linkedLoanDataEntity!
                                                  .linkedLoans![index],
                                              accountDetailsEntity:
                                                  widget.accountDetailsEntity,
                                              onInfoIconTap: (Offset offset,
                                                  LinkedLoanItemEntity entity) {
                                                _showInfoToolTip(
                                                    context: context,
                                                    offset: offset,
                                                    linkedLoanItem: entity);
                                              },
                                              onTapLinkedLoanCard: () {
                                                final linkedLoanAccount = state
                                                    .linkedLoanDataEntity
                                                    ?.linkedLoans?[index];
                                                if (state.isSupervisor ??
                                                    false) {
                                                  if (linkedLoanAccount
                                                              ?.allocatedUser !=
                                                          null &&
                                                      ((linkedLoanAccount
                                                                  ?.allocatedUser ??
                                                              false) ||
                                                          (linkedLoanAccount
                                                                  ?.isAllocatedToMyReportee ??
                                                              false))) {
                                                    widget.linkedLoanScreenActions?.navigateToAccountDetailScreen(
                                                        context,
                                                        hpaNumber:
                                                            linkedLoanAccount
                                                                ?.hpaNo,
                                                        contactNumbers: state
                                                                .linkedLoanDataEntity
                                                                ?.contactNumberList ??
                                                            [],
                                                        userName: widget
                                                                    .accountDetailsEntity
                                                                    .borrowerDetailsEntity
                                                                    ?.isIndividual ??
                                                                false
                                                            ? widget
                                                                .accountDetailsEntity
                                                                .borrowerDetailsEntity
                                                                ?.name()
                                                            : widget
                                                                .accountDetailsEntity
                                                                .borrowerDetailsEntity
                                                                ?.entityName);
                                                  } else {
                                                    _nonAllocatedUserPopup(
                                                        context,
                                                        hpaNumber:
                                                            linkedLoanAccount
                                                                    ?.hpaNo ??
                                                                "",
                                                        actions: widget
                                                            .linkedLoanScreenActions);
                                                  }
                                                } else {
                                                  if (linkedLoanAccount
                                                          ?.allocatedUser ==
                                                      false) {
                                                    _nonAllocatedUserPopup(
                                                        context,
                                                        hpaNumber:
                                                            linkedLoanAccount
                                                                    ?.hpaNo ??
                                                                "",
                                                        actions: widget
                                                            .linkedLoanScreenActions);
                                                  } else {
                                                    widget
                                                        .linkedLoanScreenActions
                                                        ?.navigateToAccountDetailScreen(
                                                            context,
                                                            hpaNumber:
                                                                linkedLoanAccount
                                                                    ?.hpaNo,
                                                            contactNumbers: state
                                                                    .linkedLoanDataEntity
                                                                    ?.contactNumberList ??
                                                                [],
                                                            userName: state
                                                                .linkedLoanDataEntity
                                                                ?.customerName);
                                                  }
                                                }
                                              },
                                            );
                                          } else {
                                            return IgnorePointer();
                                          }
                                        },
                                      ),
                                    ),
                                    // Pagination Loader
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
                    )
                  ],
                ),
              );
      }),
    );
  }

  void _nonAllocatedUserPopup(BuildContext linkedLoanContext,
      {required String hpaNumber, LinkedLoanScreenActions? actions}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_UserType"),
          image: AppAsset.document_warning,
          title: context.dispositionAndDepositionLocalization.selectOneTaskText,
          primaryButtonTitle:
              context.collectionCommonLocalization.recordPTPOrMOMText,
          secondaryButtonTitle:
              context.collectionCommonLocalization.paymentBottomBarText,
          onPrimaryButtonClick: () {
            Navigator.pop(context);
            widget.linkedLoanScreenActions?.onRecordPTPAndMOMButtonTap(
                linkedLoanContext, hpaNumber,
                accountDetailsEntity: widget.accountDetailsEntity,
                preSelectedCategories: widget.preSelectedCategories,
                preSelectedSearch: widget.preSelectedSearch);
          },
          onSecondaryButtonClick: () {
            Navigator.pop(context);
            widget.linkedLoanScreenActions
                ?.onPaymentButtonTap(linkedLoanContext, hpaNumber);
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.pop(context);
          },
        );
      },
      barrierDismissible: false,
    );
  }

  Widget _showSearchWidget(BuildContext context) {
    return SearchWidget(
      searchTextMaxLength: AllocatedAccountsConstants.kMaxLength15,
      searchFieldHintText:
          context.collectionCommonLocalization.searchFieldHintTextText,
      searchRegXText: AllocatedAccountsConstants.kSearchRegXText,
      onClickSearchIcon: (searchText) {
        context
            .read<LinkedLoanBloc>()
            .add(SearchBarSearchIconTapEvent(searchText));
      },
    );
  }

  void getSelectedFilterClosure(
      {required BuildContext context,
      required SubCategoryEntity selectedCategory}) {
    SubCategoryEntity selectedChip = selectedCategory;
    context.read<LinkedLoanBloc>().add(UpdateSelectedChipEvent(selectedChip));
  }

  void applyFiltersClosure(
      {required BuildContext context,
      required List<CategoryEntity> selectedFilterList}) {
    context
        .read<LinkedLoanBloc>()
        .add(UpdateDataOnApplyFilterListEvent(selectedFilterList));
  }

  void onCloseFilter(BuildContext context) {
    context.read<LinkedLoanBloc>().add(FilterRefreshEvent());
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

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }

  void _showInfoToolTip(
      {required BuildContext context,
      required Offset offset,
      required LinkedLoanItemEntity linkedLoanItem}) {
    showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (context) {
          return Stack(children: [
            Positioned(
              /*Global position not include safe area and we are showing
               tool tip on top of info icon so removing height of tool tip
               and set the y position*/
              top: offset.dy - Constants.kSize120,
              left: offset.dx -
                  Constants.kSize10, // As arrow position start after 10
              child: InfoWindowWidget(
                titleWidget: Material(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: Constants.kSize6),
                    color: context.getColor(AppColor.primary_white),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          style: Theme.of(context).textTheme.bodySmall,
                          "${context.allocatedAccountLocalization.postedDate} ${linkedLoanItem.dispositionAlert?.dispositionAlertDate ?? ""}",
                        ),
                        SizedBox(
                          width: Constants.kSize10,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Icon(
                            Icons.close,
                            color: context.getColor(AppColor.primary_dark_grey),
                            size: Constants.kSize24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                arrowPosition: Constants.kSize10,
              ),
            )
          ]);
        });
  }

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
        return LinkedLoanContactBottomSheet(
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

  void _showAddressListBottomSheet(
      {required BuildContext buildContext,
      List<ContactAddressEntity>? contactAddressList}) {
    List<ContactAddressEntity> addressList = [];
    addressList = contactAddressList ?? [];
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15), topRight: Radius.circular(15)),
      ),
      context: buildContext,
      builder: (context) {
        return AddressListBottomSheet(
          isEnable: true,
          contactAddressListEntity: addressList,
          isShowLinkedLoan: true,
          onNavigateButtonTap: (selectedAddress) {
            if (selectedAddress?.isNotEmpty ?? false) {
              buildContext
                  .read<LinkedLoanBloc>()
                  .add(GetLatLongEvent(address: selectedAddress ?? ""));
            }
          },
        );
      },
    );
  }

  void _navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(hpaNumber: hpaNumber);
    }));
  }

  Future<void> openMap(BuildContext context, double lat, double lng) async {
    String url = "";
    String urlAppleMaps = "";
    if (Platform.isAndroid) {
      url = "$kAndroidGoogleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await launchUrl(Uri.parse(kGoogleMapsPlayStoreUrl));
      }
    } else {
      urlAppleMaps = "$kAppleMapsUrl$lat,$lng";
      url = "$kAppleGooleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else if (await canLaunchUrl(Uri.parse(urlAppleMaps))) {
        await launchUrl(Uri.parse(urlAppleMaps));
      } else {
        await launchUrl(Uri.parse(kAppleGoolgeMapsAppStoreUrl));
      }
    }
  }
}
