import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:retrofit/http.dart";

import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "components/linked_loan_header_widget.dart";

class LinkedLoanScreen extends StatelessWidget {
  const LinkedLoanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LinkedLoanView();
  }
}

class LinkedLoanView extends StatelessWidget {
  const LinkedLoanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.allocatedAccountLocalization.linkedLoanDetailsLabelText,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          IconButton(
            icon: Icon(
              FOSIcons.search_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: AllocatedAccountsConstants.kSearchIconLabel,
            ),
            onPressed: () {},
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
                    break;
                }
              }),
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: AllocatedAccountsConstants.kBackButtonLabel,
          ),
          onPressed: () {},
        ),
      ),
      body: Column(
        children: [
          LinkedLoanHeaderWidget(
            headerTitle: "Loream ipsum Dollar",
            headerSubTitle: "Total # of Accounts: 15",
            onCallClick: () {},
            onLocationClick: () {},
          ),
        ],
      ),
    );
  }
}
