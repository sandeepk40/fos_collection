import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";
import "../../../allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../hpa_search/domain/entities/hpa_search_entity.dart";
import "../../../record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../record_ptp/presentation/ui/record_ptp_screen.dart";

class PaymentScreen extends StatelessWidget {
  HpaSearchAccountEntity hpaSearchEntity;

  PaymentScreen({required this.hpaSearchEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_record_ptp_mom_scaffold"),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kPayment,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: ValueKey("k_back_button"),
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            collectionGlobalNavigatorKey.currentState?.pop();
          },
        ),
        trailingIcons: <Widget>[
          kebabMenuButton(key: GlobalKey(),
              popList: [kRaise_a_Ticket],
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
      ),
      body: Column(
        children: [
          SearchWidgetComponent(
            isDisbaleSearch: true,
            hpaNumber: hpaSearchEntity.loanAccountNumber,
            hint: kSelectHpa,
            label: kHpa,
            isOutLinedSearchBox: true,
          ),
          SizedBox(height: Constants.kSize10),
          Expanded(
            child: Column(
              children: [
                Expanded(
                    child: Column(
                  children: [
                    AllocatedAccountCard(
                      accountName: hpaSearchEntity.accountName,
                      loanAccountNumber: hpaSearchEntity.loanAccountNumber,
                      amount: hpaSearchEntity.amount,
                      currentDemand: hpaSearchEntity.currentDemand,
                      riskType: hpaSearchEntity.riskType,
                      dDate: hpaSearchEntity.dDate,
                      ccReferred: hpaSearchEntity.ccReferred,
                      openingDPD: hpaSearchEntity.openingDPD,
                      currentDPD: hpaSearchEntity.currentDPD,
                      lastEmiDate: hpaSearchEntity.lastEmiDate,
                      caseType: hpaSearchEntity.caseType,
                      riskRatingText: hpaSearchEntity.riskRatingText,
                      riskRatingColor: hpaSearchEntity.riskRatingColor,
                      onTapCard: () {
                        if (hpaSearchEntity.allocatedUser == true) {
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(builder: (context) {
                            return AccountDetailsScreen(
                              hpaNumber: hpaSearchEntity.loanAccountNumber,
                              contactNumbers: [],
                            );
                          }));
                        }
                      },
                    ),
                  ],
                )),
                Padding(
                  padding: const EdgeInsets.all(Constants.kSize20),
                  child: Row(
                    children: [
                      Expanded(
                          child: OutlinedButtonWidget(
                        title: kSendPaymentLink,
                        onButtonPress: () {
                          openRecordPtpScreen(
                              isSendPayment: true, isCollectPayment: false);
                        },
                      )),
                      SizedBox(width: Constants.kSize20),
                      Expanded(
                          child: FilledButtonWidget(
                        onButtonPress: () {
                          openRecordPtpScreen(
                              isSendPayment: false, isCollectPayment: true);
                        },
                        title: kCollectPayment,
                      )),
                    ],
                  ),
                ),
                SizedBox(height: Constants.kSize10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void openRecordPtpScreen({bool? isSendPayment, bool? isCollectPayment}) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return BlocProvider(
        create: (context) => RecordPtpBloc(
            prefilledHpaNumber: hpaSearchEntity.loanAccountNumber,
            isSendPaymentLinkStatus: isSendPayment,
            isCollectPaymentStatus: isCollectPayment),
        child: RecordPtpScreen(),
      );
    }));
  }
}
