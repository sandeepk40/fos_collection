import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "payment_screen_actions.dart";
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";

class PaymentScreen extends StatelessWidget {
  AllocatedAccountEntity allocatedAccountEntity;
  PaymentScreenActions? paymentScreenActions;

  PaymentScreen(
      {required this.allocatedAccountEntity, this.paymentScreenActions});

  @override
  Widget build(BuildContext context) {
    return PaymentScreenView(
      allocatedAccountEntity: allocatedAccountEntity,
      paymentScreenActions: paymentScreenActions ?? PaymentScreenActions(),
    );
  }
}

class PaymentScreenView extends StatelessWidget {
  AllocatedAccountEntity allocatedAccountEntity;
  PaymentScreenActions? paymentScreenActions;

  PaymentScreenView(
      {required this.allocatedAccountEntity, this.paymentScreenActions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: PaymentScreenWidgetKeys.scaffold,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.paymentBottomBarText,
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
            paymentScreenActions?.onBackButtonTap();
          },
        ),
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [context.collectionCommonLocalization.raiseATicketText],
              onItemSelected: (onItemSelected) {
                switch (onItemSelected) {
                  case 0:
                    {
                      paymentScreenActions?.openRaiseTicketScreen(context);
                    }
                }
              }),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              SearchWidgetComponent(
                isDisableSearch: true,
                hpaNumber: allocatedAccountEntity.loanAccountNumber,
                label: context.collectionCommonLocalization.hpaText,
                hint:
                    context.dispositionAndDepositionLocalization.selectHPAText,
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
                          key: PaymentScreenWidgetKeys.accountCardKey,
                          accountName: allocatedAccountEntity.accountName,
                          loanAccountNumber:
                              allocatedAccountEntity.loanAccountNumber,
                          amount: allocatedAccountEntity.amount,
                          currentDemand: CommonUtils.formatAmountWithCommas(
                              allocatedAccountEntity.currentDemand ?? 0),
                          riskType: allocatedAccountEntity.riskType,
                          dDate: allocatedAccountEntity.dDate,
                          ccReferred: allocatedAccountEntity.ccReferred,
                          openingDPD: allocatedAccountEntity.openingDPD,
                          currentDPD: allocatedAccountEntity.currentDPD,
                          lastEmiDate: allocatedAccountEntity.lastEmiDate,
                          caseType:
                              allocatedAccountEntity.caseType ?? CaseType.PD,
                          riskRatingText: allocatedAccountEntity.riskRatingText,
                          riskRatingColor:
                              allocatedAccountEntity.riskRatingColor ??
                                  context.getColor(AppColor.primary_red),
                          contactNumberEntity:
                              allocatedAccountEntity.contactNumberList ?? [],
                          onTapCard: () {
                            if (allocatedAccountEntity.allocatedUser == true) {
                              paymentScreenActions?.openAccountDetailsScreen(
                                  context,
                                  allocatedAccountEntity:
                                      allocatedAccountEntity);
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
                            key: PaymentScreenWidgetKeys.sendPaymentButton,
                            title: context.dispositionAndDepositionLocalization
                                .sendPaymentLinkText,
                            onButtonPress: () {
                              paymentScreenActions?.openRecordPtpScreen(context,
                                  allocatedAccountEntity:
                                      allocatedAccountEntity,
                                  isSendPayment: true,
                                  isCollectPayment: false);
                            },
                          )),
                          SizedBox(width: Constants.kSize20),
                          Expanded(
                              child: FilledButtonWidget(
                            key: PaymentScreenWidgetKeys.collectPaymentButton,
                            onButtonPress: () {
                              paymentScreenActions?.openRecordPtpScreen(context,
                                  allocatedAccountEntity:
                                      allocatedAccountEntity,
                                  isSendPayment: false,
                                  isCollectPayment: true);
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
        ],
      ),
    );
  }
}
