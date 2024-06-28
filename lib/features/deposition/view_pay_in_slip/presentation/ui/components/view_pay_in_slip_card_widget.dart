import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../widgets/key_value_widget.dart";
import "../../../domain/entities/view_pay_in_slip_entity.dart";

class ViewPayInSlipCardWidget extends StatelessWidget {
  const ViewPayInSlipCardWidget({
    super.key,
    required this.viewPayInSlipEntity,
    this.onTapCard,
    this.showHorizontalMargin = true,
  });

  final Function()? onTapCard;
  final ViewPayInSlipEntity viewPayInSlipEntity;
  final bool showHorizontalMargin;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCard,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                top: Constants.kPadding16,
                bottom: Constants.kPadding16),
            margin: EdgeInsets.symmetric(
                horizontal: showHorizontalMargin
                    ? Constants.kPadding20
                    : Constants.kPadding0,
                vertical: Constants.kPadding10),
            decoration: _getCardDecoration(context),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: Constants.kPadding48),
                  child: Text(
                    "#${viewPayInSlipEntity.payInSlipNo}",
                    style: AppFonts.georamaSemiBold14.copyWith(
                        color: context.getColor(AppColor.primary_dark_grey)),
                  ),
                ),
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget(
                  "${context.dispositionAndDepositionLocalization.statusText}: ",
                  viewPayInSlipEntity.status,
                  isBold: true,
                  color: viewPayInSlipEntity.statusColor,
                ),
                const SizedBox(height: Constants.kPadding8),
                Row(
                  children: [
                    Expanded(
                      child: KeyValueWidget(
                        "${context.dispositionAndDepositionLocalization.totalAmountText}: ",
                        "$kRupees${viewPayInSlipEntity.totalAmount ?? 0.0}",
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: Constants.kSize8),
                    Padding(
                        padding: EdgeInsets.only(
                          right: Constants.kPadding20,
                        ),
                        child: Text(
                          viewPayInSlipEntity.pisUpdatedDate ?? "",
                          style: AppFonts.georamaRegular12.copyWith(
                            fontSize: 10,
                            // color: context.getColor(AppColor.primary_dark_grey),
                          ),
                          textAlign: TextAlign.right,
                        ))
                  ],
                ),
                if ((viewPayInSlipEntity.placeOfDeposit ?? "").isNotEmpty) ...[
                  const SizedBox(height: Constants.kPadding4),
                  KeyValueWidget(
                      "${viewPayInSlipEntity.placeOfDeposit == kBank ? context.dispositionAndDepositionLocalization.bankText : context.dispositionAndDepositionLocalization.mmfslBranchText}:",
                      " ${viewPayInSlipEntity.listPayInSlipBankDetailEntity?.isNotEmpty ?? false ? viewPayInSlipEntity.listPayInSlipBankDetailEntity?.first.branchName ?? "" : ""}"),
                ],
                if (viewPayInSlipEntity.statusType ==
                        ViewPayInSlipType.rejected &&
                    (viewPayInSlipEntity.reason ?? "").isNotEmpty) ...[
                  const SizedBox(height: Constants.kPadding4),
                  KeyValueWidget(
                      "${context.dispositionAndDepositionLocalization.reasonText}: ",
                      viewPayInSlipEntity.reason ?? ""),
                ]
              ],
            ),
          ),
          Positioned(
            right: Constants.kPadding20,
            top: Constants.kPadding14,
            child: RawMaterialButton(
                constraints: const BoxConstraints.tightFor(
                  width: Constants.kSize36,
                  height: Constants.kSize36,
                ),
                child: Icon(
                  FOSIcons.arrow_icon,
                  color: context.getColor(AppColor.secondary_blue),
                  size: Constants.kSize18,
                ),
                onPressed: () => {}),
          ),
        ],
      ),
    );
  }

  ShapeDecoration _getCardDecoration(BuildContext context) {
    return ShapeDecoration(
      color: context.getColor(AppColor.primary_white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          Constants.kBorderRadius10,
        ),
      ),
      shadows: const [
        BoxShadow(
          color: kShadowColor,
          blurRadius: Constants.kBorderRadius10,
        )
      ],
    );
  }
}
