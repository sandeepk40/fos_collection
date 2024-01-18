import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../widgets/key_value_widget.dart";
import "../../../allocated_accounts_constants.dart";
import "risk_type_widget.dart";

class AllocatedAccountCard extends StatelessWidget {
  const AllocatedAccountCard(
      {super.key,
      required this.accountName,
      required this.loanAccountNumber,
      required this.amount,
      this.currentDemand,
      this.riskType,
      required this.dDate,
      required this.ccReferred,
      this.openingDPD,
      this.currentDPD,
      this.lastEmiDate,
      required this.caseType,
      required this.riskRatingText,
      required this.riskRatingColor,
      this.onCallIconTap,
      this.onTapCard});

  final Function()? onCallIconTap;
  final Function()? onTapCard;
  final String accountName;
  final String loanAccountNumber;
  final String amount;
  final String? currentDemand;
  final String? lastEmiDate;
  final String dDate;
  final String? openingDPD;
  final String? currentDPD;
  final RiskType? riskType;
  final CaseType caseType;
  final bool ccReferred;
  final String riskRatingText;
  final Color riskRatingColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: AllocatedAccountsWidgetKeys.accountCardKey,
      onTap: onTapCard,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                top: Constants.kPadding16,
                bottom: Constants.kPadding16),
            margin: const EdgeInsets.symmetric(
                horizontal: Constants.kPadding20,
                vertical: Constants.kPadding10),
            decoration: _getCardDecoration(context),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: Constants.kPadding48),
                  child: Text(
                    accountName,
                    style: AppFonts.georamaSemiBold14.copyWith(
                        color: (caseType == CaseType.BD ||
                                caseType == CaseType.DL ||
                                caseType == CaseType.NPC)
                            ? context.getColor(AppColor.primary_red)
                            : context.getColor(AppColor.primary_dark_grey)),
                  ),
                ),
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget(
                    "${context.collectionCommonLocalization.hpaText}: ", loanAccountNumber),
                const SizedBox(height: Constants.kPadding8),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        KeyValueWidget(
                            caseType == CaseType.DL
                                ? "${context.allocatedAccountLocalization.disposalLossAmountText} "
                                : "${context.allocatedAccountLocalization.overdueDemandText} ",
                            amount.toString(),
                            isBold: true),
                        const SizedBox(height: Constants.kPadding4),
                        caseType == CaseType.DL || caseType == CaseType.BD
                            ? const SizedBox()
                            : KeyValueWidget(
                                "${context.allocatedAccountLocalization.currentDemandText} ",
                                currentDemand.toString(),
                                isBold: true),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: Constants.kPadding8),
                RiskTypeWidget(
                  color: riskRatingColor,
                  title: riskRatingText,
                  isCCReferred: ccReferred,
                  riskTypeEnum:
                      (caseType == CaseType.BD || caseType == CaseType.DL)
                          ? RiskType.none
                          : riskType ?? RiskType.none,
                ),
                const SizedBox(height: Constants.kPadding8),
                Container(
                    padding: const EdgeInsets.only(right: Constants.kPadding20),
                    child: const _DividerLineWidget()),
                const SizedBox(height: Constants.kPadding8),
                Container(
                  padding: const EdgeInsets.only(right: Constants.kPadding20),
                  child: caseType == CaseType.BD || caseType == CaseType.DL
                      ? _BottomBadDebtSection(
                          caseType: caseType,
                          dDate: dDate,
                          lastEmiDate: lastEmiDate)
                      : _BottomDueDateSection(
                          dDate: dDate,
                          openingDPD: openingDPD,
                          currentDPD: currentDPD),
                )
              ],
            ),
          ),
          Positioned(
            right: Constants.kPadding30,
            top: Constants.kPadding16,
            child: RawMaterialButton(
                shape: const CircleBorder(),
                fillColor: context.getColor(AppColor.primary_white),
                constraints: const BoxConstraints.tightFor(
                  width: Constants.kSize36,
                  height: Constants.kSize36,
                ),
                child: Icon(
                  FOSIcons.phone_icon,
                  color: context.getColor(AppColor.secondary_blue),
                  size: Constants.kSize18,
                ),
                onPressed: () => onCallIconTap!()),
          ),
        ],
      ),
    );
  }

  ShapeDecoration _getCardDecoration(BuildContext context) {
    var borderColor = ccReferred
        ? (caseType == CaseType.BD ||
                caseType == CaseType.DL ||
                caseType == CaseType.NPC)
            ? context.getColor(AppColor.primary_red)
            : context.getColor(AppColor.primary_dark_grey)
        : (caseType == CaseType.BD ||
                caseType == CaseType.DL ||
                caseType == CaseType.NPC)
            ? context.getColor(AppColor.primary_red)
            : Colors.transparent;
    return ShapeDecoration(
      color: context.getColor(AppColor.primary_white),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            Constants.kBorderRadius10,
          ),
          side: BorderSide(color: borderColor)),
      shadows: const [
        BoxShadow(
          color: kShadowColor,
          blurRadius: Constants.kBorderRadius10,
        )
      ],
    );
  }
}

class _DividerLineWidget extends StatelessWidget {
  const _DividerLineWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AllocatedAccountsConstants.kDefaultValueOne.toDouble(),
      color: context.getColor(AppColor.primary_light_grey1),
    );
  }
}

class _KeyValueColumn extends StatelessWidget {
  const _KeyValueColumn({required this.fieldKey, required this.fieldValue});

  final String fieldValue;
  final String fieldKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fieldKey,
          style: AppFonts.georamaRegular12,
        ),
        const SizedBox(height: Constants.kSize5),
        Text(
          fieldValue,
          style: AppFonts.georamaSemiBold12,
        ),
      ],
    );
  }
}

class _BottomDueDateSection extends StatelessWidget {
  final String dDate;
  final String? openingDPD;
  final String? currentDPD;

  const _BottomDueDateSection(
      {required this.dDate, this.openingDPD, this.currentDPD});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _KeyValueColumn(
            fieldKey: context.allocatedAccountLocalization.dueDateText, fieldValue: dDate),
        _KeyValueColumn(
            fieldKey: context.allocatedAccountLocalization.openingDPDText,
            fieldValue: openingDPD.toString()),
        _KeyValueColumn(
            fieldKey: context.allocatedAccountLocalization.currentDPDText,
            fieldValue: currentDPD.toString()),
      ],
    );
  }
}

class _BottomBadDebtSection extends StatelessWidget {
  final CaseType caseType;
  final String dDate;
  final String? lastEmiDate;

  const _BottomBadDebtSection(
      {required this.caseType, required this.dDate, required this.lastEmiDate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _KeyValueColumn(
            fieldKey: caseType == CaseType.BD
                ? context.allocatedAccountLocalization.bdDateText
                : context.allocatedAccountLocalization.dlDateText,
            fieldValue: dDate,
          ),
        ),
        Expanded(
          child: _KeyValueColumn(
            fieldKey: context.allocatedAccountLocalization.lastEmiDateText,
            fieldValue: lastEmiDate.toString(),
          ),
        ),
      ],
    );
  }
}
