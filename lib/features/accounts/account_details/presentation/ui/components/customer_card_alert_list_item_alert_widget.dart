import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/components/info_window_widget.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../domain/entities/account_details_alert_entity.dart";

class CustomerCardAlertListItemWidget extends StatelessWidget {
  final TextStyle? fontStyle;
  final double? textRightPadding;
  final double? textLeftPadding;
  final double? textTopPadding;
  final double? textBottomPadding;
  final double? width;
  final bool showInfoWindow;
  final Function(AlertType)? onClickAlert;
  final AccountDetailsAlertEntity? alertEntity;
  final Color? prefixIconColor;
  final Color? sufixIconColor;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final String? userMessageTitle;
  final String? userMessageInfo;
  final bool? isEnable;
  final String? suffixText;
  final AlertType? alertType;

  CustomerCardAlertListItemWidget(
      {this.prefixIcon,
      this.suffixIcon,
      this.prefixIconColor,
      this.sufixIconColor,
      this.fontStyle,
      this.textRightPadding,
      this.textLeftPadding,
      this.textTopPadding,
      this.isEnable,
      this.textBottomPadding,
      this.width,
      this.showInfoWindow = false,
      this.onClickAlert,
      this.alertEntity,
      this.userMessageTitle,
      this.userMessageInfo,
        this.suffixText,
        this.alertType});

  @override
  Widget build(BuildContext context) {
     // Check if alertEntity is null and handle accordingly
    final alertEntitySafe = alertEntity ?? AccountDetailsAlertEntity(alertType: alertType ?? AlertType.none, ); // Provide a default empty instance

    ValueNotifier<bool> valueNotifierInfoWindow = ValueNotifier(false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: valueNotifierInfoWindow,
          builder: (BuildContext context, bool value, Widget? child) {
            return Visibility(
              visible: value,
              child: InfoWindowWidget(
                onClickClose: () {},
                titleWidget: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: RichText(
                        text: TextSpan(children: [
                          TextSpan(
                              text: _getBubbleMessage(context, alertEntitySafe),
                              style: AppFonts.georamaRegular12),
                          TextSpan(
                              text: alertEntitySafe?.amount != null
                                  ? "${CommonUtils.formatAmountWithCommas(alertEntitySafe?.amount ?? 0)}"
                                  : alertEntitySafe?.date,
                              style: AppFonts.georamaSemiBold12),
                          TextSpan(
                              text: alertEntitySafe?.alertType ==
                                      AlertType.aicPendingStatus
                                  ? " ${context.allocatedAccountLocalization.pendingFoCustomer} "
                                  : null,
                              style: AppFonts.georamaRegular12)
                        ]),
                      ),
                    ),
                    SizedBox(width: Constants.kSize10),
                    InkWell(
                      onTap: () {
                        valueNotifierInfoWindow.value =
                            !valueNotifierInfoWindow.value;
                      },
                      child: Icon(
                          key: key,
                          FOSIcons.close,
                          size: Constants.kSize20,
                          color: context.getColor(AppColor.primary_dark_grey)),
                    )
                  ],
                ),
              ),
            );
          },
        ),
        InkWell(
          onTap: () {
            switch (alertEntitySafe?.alertType ?? AlertType.none) {
              case AlertType.nachStatus:
              case AlertType.rcUpdateStatus:
              case AlertType.linkedLoans:
                onClickAlert?.call(alertEntitySafe?.alertType ?? AlertType.none);
                break;

              case AlertType.settlement:
              case AlertType.preApprovedSettlement:
              case AlertType.aicPendingStatus:
                valueNotifierInfoWindow.value = !valueNotifierInfoWindow.value;
                break;

              case AlertType.none:
              case AlertType.legalInitiated:
              case AlertType.repossessStatus:
                onClickAlert?.call(alertEntitySafe?.alertType ?? AlertType.none);
                break;
            }
          },
          child: Container(
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Constants.kBorderRadius10,
                ),
              ),
              color: context.getColor(
                (isEnable ?? false)
                    ? AppColor.secondary_light_blue2
                    : AppColor.primary_background_grey,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                textLeftPadding ?? Constants.kPadding14,
                textTopPadding ?? Constants.kPadding12,
                textRightPadding ?? Constants.kPadding14,
                textBottomPadding ?? Constants.kPadding12,
              ),
              child: Row(
                children: [
                  Icon(
                      key: key,
                      prefixIcon,
                      size: Constants.kSize20,
                      color: context.getColor(_getIconColor(alertEntitySafe))),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: Constants.kPadding8),
                      child: Text(
                        _getAlertTitle(context, alertEntitySafe) ?? "",
                        style: fontStyle ?? AppFonts.georamaMedium14,
                      ),
                    ),
                  ),
                  Text(suffixText ?? "", style:TextStyle(fontSize: Constants.kSize14, color: context.getColor(AppColor.secondary_blue))),
                  alertEntitySafe!.alertType!= AlertType.rcUpdateStatus?  Icon(
                      key:
                      key,
                      suffixIcon,
                      size: Constants.kSize16,
                      color: context.getColor((isEnable ?? false)
                          ? AppColor.secondary_blue
                          : AppColor.dark_error_red)) :Container()
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  String? _getAlertTitle(
      BuildContext context, AccountDetailsAlertEntity? alertEntity) {
    switch (alertEntity?.alertType ?? AlertType.none) {
      case AlertType.preApprovedSettlement:
        return "${context.allocatedAccountLocalization.preApprovedSettlementOfferAvailable}";
      case AlertType.settlement:
        return "${context.allocatedAccountLocalization.settlementOfferAvailable}";
      case AlertType.legalInitiated:
        String legalInitated =
            "${context.allocatedAccountLocalization.legalInitiated}";
        if (alertEntity?.date != null &&
            alertEntity?.date?.trim().isNotEmpty == true) {
          return "$legalInitated ${context.allocatedAccountLocalization.on} ${alertEntity!.date}";
        }
        return legalInitated;
      case AlertType.rcUpdateStatus:
        return "${context.allocatedAccountLocalization.rcUpdatedText}";
      case AlertType.nachStatus:
        String value = CommonUtils.capitalizeEachWord(
            (alertEntity?.loanBankAccount?.nachStatus ?? kInActive)
                .toLowerCase());
        switch (value) {
          case kPending:
            return "${context.collectionCommonLocalization.nachPending}";

          case kDeclined:
            return "${context.collectionCommonLocalization.nachDeclined}";

          default:
            return "${context.collectionCommonLocalization.nachInActive}";
        }

      case AlertType.linkedLoans:
        return "${context.allocatedAccountLocalization.viewLinkedLoanUpdates}";

      case AlertType.none:
        break;
      case AlertType.repossessStatus:
        String repossesed =
            "${context.allocatedAccountLocalization.repossessionDone}";
        if (alertEntity?.date != null &&
            alertEntity?.date?.trim().isNotEmpty == true) {
          return "$repossesed ${context.allocatedAccountLocalization.on} ${alertEntity!.date}";
        }
        return repossesed;
      case AlertType.aicPendingStatus:
        return "${context.allocatedAccountLocalization.penalChargesPending}";
    }
    return null;
  }

  String? _getBubbleMessage(
      BuildContext context, AccountDetailsAlertEntity? alertEntity) {
    switch (alertEntity?.alertType ?? AlertType.none) {
      case AlertType.preApprovedSettlement:
      case AlertType.settlement:
        return "${context.allocatedAccountLocalization.settlementValidTill} : ";
      case AlertType.legalInitiated:
        break;
      case AlertType.rcUpdateStatus:
        break;
      case AlertType.nachStatus:
        break;
      case AlertType.linkedLoans:
        break;
      case AlertType.none:
        break;
      case AlertType.repossessStatus:
        break;
      case AlertType.aicPendingStatus:
        return "${context.allocatedAccountLocalization.totalPenalChargesOf} ";
    }
    return null;
  }

  AppColor _getIconColor(AccountDetailsAlertEntity? alertEntity) {
    switch (alertEntity?.alertType ?? AlertType.none) {
      case AlertType.legalInitiated:
      case AlertType.nachStatus:
      case AlertType.rcUpdateStatus:
      case AlertType.repossessStatus:
        return AppColor.dark_error_red;

      case AlertType.preApprovedSettlement:
      case AlertType.settlement:
      case AlertType.linkedLoans:
        return AppColor.dark_error_red;
      case AlertType.aicPendingStatus:
      case AlertType.none:
        return AppColor.secondary_blue;
    }
  }
}
