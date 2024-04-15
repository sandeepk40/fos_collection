import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/components/info_window_widget.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/AlertEntity.dart";

class AlertWidget extends StatelessWidget {
  final String title;
  final TextStyle? fontStyle;
  final double? textRightPadding;
  final double? textLeftPadding;
  final double? textTopPadding;
  final double? textBottomPadding;
  final double? width;
  final bool showInfoWindow;
  Function(AlertType)? onClickAlert;
  AlertEntity? alertEntity;
  final Color? prefixIconColor;
  final Color? sufixIconColor;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  String? infoWindowTitleKey;
  String? infoWindowTitleValue;

  AlertWidget({
    required this.title,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixIconColor,
    this.sufixIconColor,
    this.fontStyle,
    this.textRightPadding,
    this.textLeftPadding,
    this.textTopPadding,
    this.textBottomPadding,
    this.width,
    this.showInfoWindow = false,
    this.onClickAlert,
    this.alertEntity,
  });

  @override
  Widget build(BuildContext context) {
    ValueNotifier<bool> valueNotifierInfoWindow = ValueNotifier(false);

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
                              text: "${context.allocatedAccountLocalization.settlementValidTill}: ",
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
                      child:  Icon(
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
            switch(alertEntity?.alertType ?? AlertType.none){
              case AlertType.preApprovedSettlement:
              case AlertType.settlement:
              case AlertType.nachStatus:
              case AlertType.linkedLoans:
                  onClickAlert?.call(alertEntity?.alertType ?? AlertType.none);
                  break;
              case AlertType.info:
                    valueNotifierInfoWindow.value = !valueNotifierInfoWindow.value;
                    break;
              case AlertType.none:
                onClickAlert?.call(alertEntity?.alertType ?? AlertType.none);
                    break;
            }

            /*if (alertEntity?.alertType == AlertType.nachStatus && alertEntity?.nachCurrentStatusTypes == NachStatus.inActive.stringValue) {
              onClickAlert?.call(alertEntity?.alertType ?? AlertType.none);
            } else {
              if (showInfoWindow) {
                valueNotifierInfoWindow.value = !valueNotifierInfoWindow.value;
              }
            }*/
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
                      padding: const EdgeInsets.only(left: Constants.kPadding8),
                      child: Text(
                        title,
                        style: fontStyle ?? AppFonts.georamaMedium14,
                      ),
                    ),
                  ),
                  Icon(
                      key: key,
                      suffixIcon,
                      size: Constants.kSize16,
                      color: context.getColor(AppColor.secondary_blue)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
