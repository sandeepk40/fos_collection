import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../account_details/presentation/ui/accounts_details_screen.dart";
import "../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../../allocated_accounts/domain/entities/allocated_account_entity.dart";
import "../../../../allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../../allocated_accounts/presentation/ui/components/search_widget.dart";
import "../../../../record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../bloc/home/home_screen_bloc.dart";

class HomeScreenSearch extends StatelessWidget {
  const HomeScreenSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarFullScreenWidget(
          titleWidget: showSearchWidget(context),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            IconButton(
              icon: Icon(
                FOSIcons.kebab_menu,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: kMenuIconLabel,
              ),
              onPressed: () {},
            ),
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
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Visibility(
                  visible: state.isSearched && state.listAccounts.isNotEmpty,
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: Constants.kPadding20,
                        left: Constants.kPadding16,
                        bottom: Constants.kPadding10),
                    child: Text.rich(
                      TextSpan(
                        text:
                            "${state.listAccounts.length}${AllocatedAccountsConstants.AllocatedAccountSearchResultText1}",
                        style: Theme.of(context).textTheme.bodyLarge,
                        children: <InlineSpan>[
                          TextSpan(
                            text:
                                "${AllocatedAccountsConstants.AllocatedAccountSearchResultText2} ${state.searchText}",
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.left,
                    ),
                  )),
              (state.status == HomeScreenStatus.searchLoading)
                  ? Expanded(child: const CustomLoadingIndicator())
                  : (state.listAccounts.isNotEmpty)
                      ? AccountsListSearchWidget(
                          listAccounts: state.listAccounts)
                      : (state.status == HomeScreenStatus.searchStarted)
                          ? IgnorePointer()
                          : _NoDataFoundWidget(
                              searchText: state.searchText,
                            ),
            ],
          );
        }));
  }

  Widget showSearchWidget(BuildContext context) {
    return SearchWidget(
      onClickSearchIcon: (searchText) {
        context
            .read<HomeScreenBloc>()
            .add(HomeSearchIconTapEvent(searchText: searchText));
      },
    );
  }
}

class AccountsListSearchWidget extends StatelessWidget {
  final List<AllocatedAccountEntity> listAccounts;

  const AccountsListSearchWidget({super.key, required this.listAccounts});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount:
            listAccounts.length + AllocatedAccountsConstants.kDefaultValueOne,
        itemBuilder: (BuildContext context, int index) {
          if (index < listAccounts.length) {
            return AllocatedAccountCard(
              accountListingEntity: listAccounts[index],
              onTapCard: () {
                if (listAccounts[index].allocatedUser != null &&
                    !listAccounts[index].allocatedUser!) {
                  _allocatedNonAllocatedUserPopup(
                      context, listAccounts[index].loanAccountNumber);
                } else {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return AccountDetailsScreen(
                        hpaNumber: listAccounts[index].loanAccountNumber);
                  }));
                }
              },
            );
          } else {
            return Container(); // Placeholder at the end
          }
        },
      ),
    );
  }

  void _allocatedNonAllocatedUserPopup(BuildContext context, String hpaNumber) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_UserType"),
          image: AppAsset.document_warning,
          title: kSelectOneTask,
          primaryButtonTitle: kRecordPtpMom,
          secondaryButtonTitle: kPayment,
          onPrimaryButtonClick: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return RecordPtpScreen(
                  hpaNumber: hpaNumber, isFromLandingPageSearch: true);
            }));
          },
          onSecondaryButtonClick: () {
            Navigator.pop(context);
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              context.getAsset(AppAsset.searching_database),
              package: "dls",
            ),
            Padding(
              padding: const EdgeInsets.only(
                  top: Constants.kPadding16,
                  left: Constants.kPadding8,
                  right: Constants.kPadding8),
              child: Text(
                noRecFoundMsg,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
