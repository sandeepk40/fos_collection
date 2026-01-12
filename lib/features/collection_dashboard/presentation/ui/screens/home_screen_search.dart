import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/search_bar/search_bar_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../../accounts/account_details/presentation/ui/view_soa_screen.dart";
import "../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../common/soa/component/bloc/soa_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "../../bloc/home/home_screen_bloc.dart";
import "home_screen_search_actions.dart";

class HomeScreenSearch extends StatelessWidget {
  final HomeScreenSearchActions? homeScreenSearchActions;
  TimerService? timerService;

  HomeScreenSearch({super.key, HomeScreenSearchActions? actions})
      : homeScreenSearchActions = actions ?? HomeScreenSearchActions();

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

  void _navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
        builder: (context) {
          return RecordPtpPage(hpaNumber: hpaNumber);
        }));
  }

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: const ValueKey("k_home_screen_search_scaffold"),
        appBar: AppBarFullScreenWidget(
          titleWidget: showSearchWidget(context),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  context.collectionCommonLocalization.raiseATicketText
                ],
                onItemSelected: (onItemSelected) {
                  switch (onItemSelected) {
                    case 0:
                      {
                        homeScreenSearchActions?.onHelpDeskKebabMenuTap();
                      }
                  }
                }),
          ],
          leadingIcon: IconButton(
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel:
                  context.collectionCommonLocalization.backButtonLabelText,
            ),
            onPressed: () {
              context
                  .read<CollectionDashboardBloc>()
                  .add(FetchNotificationEvent());
              Navigator.pop(context);
            },
          ),
        ),
        body: MultiBlocListener(
            listeners: [
              BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
                  listener: (context, state) {
                if (state.status ==
                    CloudTelephonyStateStatus.contactListBottomSheet) {
                  showContactListBottomSheet(
                      context, state.contactNumberListEntity);
                } else if (state.status ==
                    CloudTelephonyStateStatus.noDataFound) {
                  context.showSnackBarView(state.message.toString());
                } else if (state.status ==
                    CloudTelephonyStateStatus.callStarted) {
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
                  _navigateToRecordPTP(state.hpaNumber ?? "");
                } else if (state.status ==
                    CloudTelephonyStateStatus.callStatusFailure) {
                  _stopTimer();
                  Navigator.pop(context);
                  if (state.hasMultipleContactNumbers ?? false) {
                    showContactListBottomSheet(
                        context, state.contactNumberListEntity);
                  } else {
                    _navigateToRecordPTP(state.hpaNumber ?? "");
                  }
                }
              }),
              BlocListener<HomeScreenBloc, HomeScreenCompletedState>(
                  listener: (context, state) {
                if (state.status == HomeScreenStatus.failure) {
                  CommonUtils.showSnackBar(state.errorMessage, context);
                }
              })
            ],
            child: BlocBuilder<HomeScreenBloc, HomeScreenCompletedState>(
                builder: (context, state) {
              if (state.status == HomeScreenStatus.initial) {
                return IgnorePointer(
                  key: const ValueKey("k_home_screen_search_initial"),
                );
              } else if (state.status == HomeScreenStatus.searchLoading) {
                return Center(
                    child: const CustomLoadingIndicator(
                  key: const ValueKey("k_home_screen_search_loading_indicator"),
                ));
              } else if (state.listAccounts.isNotEmpty) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Visibility(
                        key: const ValueKey("k_home_screen_search_count_text"),
                        visible:
                            state.isSearched && state.listAccounts.isNotEmpty,
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: Constants.kPadding20,
                              left: Constants.kPadding16,
                              bottom: Constants.kPadding10),
                          child: Text.rich(
                            TextSpan(
                              text:
                                  "${state.listAccounts.length} ${context.collectionCommonLocalization.allocatedAccountSearchResultText1Text} ",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                              children: <InlineSpan>[
                                TextSpan(
                                  text:
                                      "${context.collectionCommonLocalization.allocatedAccountSearchResultText2Text} ",
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                TextSpan(
                                  text: "\'${state.searchText}\'",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            style: Theme.of(context).textTheme.bodySmall,
                            textAlign: TextAlign.left,
                          ),
                        )),
                    AccountsListSearchWidget(
                      accountListKey:
                          const ValueKey("k_home_screen_search_accountList"),
                      listAccounts: state.listAccounts,
                      actions: homeScreenSearchActions,
                      isSupervisor:
                          state.userInfoEntity?.isSupervisor() ?? false,
                    )
                  ],
                );
              } else {
                return NoDataFoundWidget(
                  noDataWidgetKey:
                      const ValueKey("k_home_screen_search_no_data"),
                  searchText: state.searchText,
                );
              }
            })),
      ),
    );
  }

  Widget showSearchWidget(BuildContext context) {
    return SearchWidget(
      searchTextMaxLength: AllocatedAccountsConstants.kMaxLength15,
      searchFieldHintText:
          context.collectionCommonLocalization.globalSearchFieldHintText,
      searchRegXText: AllocatedAccountsConstants.kSearchRegXText,
      onClickSearchIcon: (searchText) {
        context
            .read<HomeScreenBloc>()
            .add(SearchScreenSearchIconTapEvent(searchText: searchText));
      },
    );
  }
}

class AccountsListSearchWidget extends StatelessWidget {
  final List<AllocatedAccountEntity> listAccounts;
  final Key? accountListKey;
  final HomeScreenSearchActions? actions;

  AccountsListSearchWidget(
      {required this.listAccounts,
      this.accountListKey,
      this.actions,
      this.isSupervisor = false});
  final bool isSupervisor;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      key: accountListKey,
      shrinkWrap: true,
      itemCount:
          listAccounts.length + AllocatedAccountsConstants.kDefaultValueOne,
      itemBuilder: (BuildContext context, int index) {
        if (index < listAccounts.length) {
          return AllocatedAccountCard(
            isGlobalSearch: true,
            hasLinkedLoan: listAccounts[index].hasLinkedLoan ?? false,
            isAllocatedToMyReportee:
                listAccounts[index].isAllocatedToMyReportee,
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
            contactNumberEntity: listAccounts[index].contactNumberList ?? [],
            is3BrokenPTP: listAccounts[index].is3BrokenPTP ?? false,
            penalCharges: listAccounts[index].penalCharges,
            key: const ValueKey("k_home_screen_search_account_card"),
            nachStatus: listAccounts[index].nachStatus,
            isIndividual: listAccounts[index].isIndividual,
            onTapCard: () {
              final listAccount = listAccounts[index];
              if (isSupervisor) {
                if (listAccount.allocatedUser != null &&
                    ((listAccount.allocatedUser ?? false) ||
                        (listAccount.isAllocatedToMyReportee ?? false))) {
                  _navigateToAccountDetailScreen(context, listAccount);
                } else {
                  _nonAllocatedUserPopup(
                      context,
                      listAccount.loanAccountNumber,
                      listAccount.accountType ?? "",
                      UserSessionInfo().userInfoEntity.empCode ?? "");
                }
              } else {
                if (listAccount.allocatedUser != null &&
                    !listAccount.allocatedUser!) {
                  _nonAllocatedUserPopup(
                      context,
                      listAccount.loanAccountNumber,
                      listAccount.accountType ?? "",
                      UserSessionInfo().userInfoEntity.empCode ?? "");
                } else {
                  _navigateToAccountDetailScreen(context, listAccount);
                }
              }
            },
          );
        } else {
          return Container(); // Placeholder at the end
        }
      },
    );
  }

  void _navigateToAccountDetailScreen(
      BuildContext context, AllocatedAccountEntity listAccount) {
    Navigator.push(
        context,
        MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.accountDetails),
            builder: (context) {
              return AccountDetailsScreen(
                hpaNumber: listAccount.loanAccountNumber,
                contactNumbers: listAccount.contactNumberList ?? [],
                userName: listAccount.accountName,
                customerEmail: listAccount.customerEmail ?? "",
                contactAddresses: listAccount.addressEntity ?? [],
              );
            }));
  }

  void _nonAllocatedUserPopup(BuildContext context, String hpaNumber,
      String contractType, String empCode) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_UserType"),
          image: AppAsset.document_warning,
          isGlobalSearch: true,
          title: context.dispositionAndDepositionLocalization.selectOneTaskText,
          primaryButtonTitle:
              context.collectionCommonLocalization.recordPTPOrMOMText,
          secondaryButtonTitle:
              context.collectionCommonLocalization.paymentBottomBarText,
          onPrimaryButtonClick: () {
            actions?.onRecordPTPAndMOMButtonTap(context, hpaNumber);
          },
          onSecondaryButtonClick: () {
            actions?.onPaymentButtonTap(context, hpaNumber);
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.pop(context);
          },
          onSoaButtonClick: () {
            Navigator.pop(context);
            collectionGlobalNavigatorKey.currentState?.push(
              MaterialPageRoute(
                settings: RouteSettings(name: AppRouteNames.viewSOAScreen),
                builder: (buildContext) {
                  return MultiBlocProvider(
                    providers: [
                      BlocProvider<SOABloc>(
                        create: (BuildContext context) => SOABloc(),
                      ),
                    ],
                    child: ViewSOAScreen(
                        contractNo: hpaNumber,
                        empCode: empCode,
                        contractType: contractType),
                  );
                },
              ),
            );
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
