import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import '../../../../../core/collection_enums.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../widgets/key_value_widget.dart';

class ViewPayInSlipCardWidget extends StatelessWidget {
  const ViewPayInSlipCardWidget({
    super.key,
    this.payInSlipsType,
    this.onTapCard,
  });

  final ViewPayInSlipsType? payInSlipsType;
  final Function()? onTapCard;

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
                    "#75628889423937481",
                    style: AppFonts.georamaSemiBold14.copyWith(
                        color: context.getColor(AppColor.primary_dark_grey)),
                  ),
                ),
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget(
                  "Status: ",
                  "Pending",
                  isBold: true,
                  color: context.getColor(AppColor.secondary_orange),
                ),
                const SizedBox(height: Constants.kPadding8),
                Row(
                  children: [
                    KeyValueWidget("Total amount: ", "₹XXXXXX"),
                    Spacer(),
                    Padding(
                        padding: EdgeInsets.only(
                          right: Constants.kPadding20,
                        ),
                        child: Text(
                          "24 May 2023",
                          style: AppFonts.georamaRegular10.copyWith(
                            color: context.getColor(AppColor.primary_dark_grey),
                          ),
                          textAlign: TextAlign.right,
                        ))
                  ],
                ),
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget("Bank: ", "HDFC-CA-5700000466620"),
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget("Reason: ",
                    "Pay-in slip & bank acknowledgement slip amount mismatch"),
              ],
            ),
          ),
          Positioned(
            right: Constants.kPadding20,
            top: Constants.kPadding14,
            child: IconButton(
              icon: Icon(
                FOSIcons.arrow_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.secondary_blue),
                semanticLabel: "menuIcon",
              ),
              onPressed: () {
                //TODO: Kebab Menu refer COL-137 point 3
              },
            ),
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
