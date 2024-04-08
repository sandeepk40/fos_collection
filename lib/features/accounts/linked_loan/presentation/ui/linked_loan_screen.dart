import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:retrofit/http.dart";

import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../allocated_accounts/presentation/ui/components/chip_filter_widget.dart";
import "components/linked_loan_card_widget.dart";
import "components/linked_loan_header_widget.dart";

class LinkedLoanScreen extends StatelessWidget {
  const LinkedLoanScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CloudTelephonyBloc()),
      ],
      child: LinkedLoanView(),
    );
  }
}

class LinkedLoanView extends StatefulWidget {
  const LinkedLoanView({super.key});

  @override
  State<LinkedLoanView> createState() => _LinkedLoanViewState();
}

class _LinkedLoanViewState extends State<LinkedLoanView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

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
          onPressed: () {
            Navigator.pop(context);
          },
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
          // Visibility(
          //   visible: true,
          //   child: Padding(
          //     padding: EdgeInsets.only(
          //         top: Constants.kPadding20,
          //         left: Constants.kPadding10,
          //         bottom: Constants.kPadding10),
          //     child:
          //     ChipFilterWidget([],
          //       [],
          //       4,
          //       SearchFilterEntity(),
          //       selectedFilterClosure,
          //       applyFiltersClosure,
          //       onCloseFilter,
          // ),
          // ),
          // ),
          Expanded(
            child: ListView.builder(
              itemCount: 1,
              itemBuilder: (BuildContext context, int index) {
                return LinkedLoanCardWidget();
              },
            ),
          )
        ],
      ),
    );
  }
}
