import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/components/info_window_widget.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";

class SettlementAlertWidget extends StatelessWidget {
  final String title;
  final IconData prefixIcon;
  final TextStyle? fontStyle;
  final double? textRightPadding;
  final double? textLeftPadding;
  final double? textTopPadding;
  final double? textBottomPadding;
  final double? width;
  final bool? showInfoWindow;

  const SettlementAlertWidget({
    required this.title,
    required this.prefixIcon,
    this.fontStyle,
    this.textRightPadding,
    this.textLeftPadding,
    this.textTopPadding,
    this.textBottomPadding,
    this.width,
    this.showInfoWindow,
  });

  @override
  Widget build(BuildContext context) {
    ValueNotifier<bool> valueNotifierInfoWindow =
        ValueNotifier(showInfoWindow ?? false);

    return Column(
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
                              text:
                                  "${context.allocatedAccountLocalization.settlementValidTill}: ",
                              style: AppFonts.georamaRegular12),
                          TextSpan(
                              text: "27-May-2024",
                              style: AppFonts.georamaSemiBold12)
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
            valueNotifierInfoWindow.value = !valueNotifierInfoWindow.value;
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: Constants.kPadding14),
            child: Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    Constants.kBorderRadius10,
                  ),
                ),
                color: context.getColor(
                  AppColor.secondary_light_blue2,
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
                        color: context.getColor(AppColor.secondary_blue)),
                    Expanded(
                      child: Padding(
                        padding:
                            const EdgeInsets.only(left: Constants.kPadding8),
                        child: Text(
                          title,
                          style: fontStyle ?? AppFonts.georamaMedium14,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
