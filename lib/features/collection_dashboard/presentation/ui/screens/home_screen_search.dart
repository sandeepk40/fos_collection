import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/components/search_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../bloc/home/home_screen_bloc.dart";

class HomeScreenSearch extends StatelessWidget {
  const HomeScreenSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: const ValueKey("k_home_screen_search_scaffold"),
        appBar: AppBarFullScreenWidget(
          titleWidget: showSearchWidget(context),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            kebabMenuButton(key: GlobalKey(),
                popList: [context.collectionCommonLocalization.raiseATicketText],
                onItemSelected: (onItemSelected) {
                  switch (onItemSelected) {
                    case 0:
                      {
                        collectionGlobalNavigatorKey.currentState?.push(
                            MaterialPageRoute(
                                builder: (context) {
                                  return RaiseATicketScreen();
                                }));
                      }
                  }
                }),
          ],
          leadingIcon: IconButton(
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: kBackButtonLabel,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: BlocConsumer<HomeScreenBloc, HomeScreenCompletedState>(
            listener: (context, state) {
          if (state.status == HomeScreenStatus.failure) {
            CommonUtils.showSnackBar(state.errorMessage, context);
          }
        }, builder: (context, state) {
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
                    visible: state.isSearched && state.listAccounts.isNotEmpty,
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: Constants.kPadding20,
                          left: Constants.kPadding16,
                          bottom: Constants.kPadding10),
                      child: Text.rich(
                        TextSpan(
                          text:
                              "${state.listAccounts.length} ${context.allocatedAccountLocalization.allocatedAccountSearchResultText1Text}",
                          style: Theme.of(context).textTheme.bodyLarge,
                          children: <InlineSpan>[
                            TextSpan(
                              text:
                                  "${context.allocatedAccountLocalization.allocatedAccountSearchResultText2Text} ${state.searchText}",
                              style: Theme.of(context).textTheme.bodyLarge,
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
                    listAccounts: state.listAccounts)
              ],
            );
          } else {
            return NoDataFoundWidget(
              noDataWidgetKey: const ValueKey("k_home_screen_search_no_data"),
              searchText: state.searchText,
            );
          }
        }));
  }

  Widget showSearchWidget(BuildContext context) {
    return SearchWidget(
      searchTextMaxLength: AllocatedAccountsConstants.kMaxLength15,
      searchFieldHintText: context.allocatedAccountLocalization.searchFieldHintTextText,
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
  const AccountsListSearchWidget(
      {required this.listAccounts, this.accountListKey});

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
            key: const ValueKey("k_home_screen_search_account_card"),
            onTapCard: () {
              if (listAccounts[index].allocatedUser != null &&
                  !listAccounts[index].allocatedUser!) {
                _nonAllocatedUserPopup(
                    context, listAccounts[index].loanAccountNumber);
              } else {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return AccountDetailsScreen(
                    hpaNumber: listAccounts[index].loanAccountNumber,
                    contactNumbers: listAccounts[index].contactNumberList ?? [],
                  );
                }));
              }
            },
          );
        } else {
          return Container(); // Placeholder at the end
        }
      },
    );
  }

  void _nonAllocatedUserPopup(BuildContext context, String hpaNumber) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_UserType"),
          image: AppAsset.document_warning,
          title: kSelectOneTask,
          primaryButtonTitle: context.collectionCommonLocalization.recordPTPOrMOMText,
          secondaryButtonTitle: context.collectionCommonLocalization.paymentBottomBarText,
          onPrimaryButtonClick: () {
            Navigator.pop(context);
            collectionGlobalNavigatorKey.currentState
                ?.push(MaterialPageRoute(builder: (context) {
              return BlocProvider(
                create: (context) => RecordPtpBloc()
                  ..add(GetAllocatedAccountEvent(
                      hpaNumber: hpaNumber, isAllocatedUser: false)),
                child: RecordPtpScreen(),
              );
            }));
          },
          onSecondaryButtonClick: () {
            Navigator.pop(context);
            collectionGlobalNavigatorKey.currentState
                ?.push(MaterialPageRoute(builder: (context) {
              return BlocProvider(
                create: (context) => RecordPtpBloc()
                  ..add(GetAllocatedAccountEvent(
                      hpaNumber: hpaNumber,
                      isAllocatedUser: false,
                      isSendPaymentLinkStatus: false,
                      isCollectPaymentStatus: true)),
                child: RecordPtpScreen(),
              );
            }));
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
}
