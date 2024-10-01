import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class NudgeActivityWidget extends StatelessWidget {
  final Color nudgeTextColor;
  final Color nudgeBackground;
  final String nudgeText;
  final bool roundedTop;
  final bool roundedBottom;
  final double? height;
  final double? paddingTop;

  NudgeActivityWidget({
    Key? key,
    required this.nudgeTextColor,
    required this.nudgeText,
    this.height,
    this.paddingTop,
    required this.nudgeBackground,
    this.roundedTop = true,
    this.roundedBottom = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? Constants.kSize50,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: roundedTop && roundedBottom
            ? BorderRadius.only(
                topLeft: Radius.circular(Constants.kSize8),
                topRight: Radius.circular(Constants.kSize8),
                bottomLeft: Radius.circular(Constants.kSize8),
                bottomRight: Radius.circular(Constants.kSize8),
              )
            : roundedTop
                ? BorderRadius.only(
                    topLeft: Radius.circular(Constants.kSize10),
                    topRight: Radius.circular(Constants.kSize10),
                  )
                : BorderRadius.only(
                    bottomLeft: Radius.circular(Constants.kSize10),
                    bottomRight: Radius.circular(Constants.kSize10),
                  ),
        boxShadow: [
          BoxShadow(
            color: nudgeBackground,
            offset: Offset(0, Constants.kSize4),
          )
        ],
      ),
      child: Padding(
        padding:
            EdgeInsets.only(left: Constants.kSize20, top: paddingTop ?? 0.0),
        child: Row(
          children: [
            Icon(
              FOSIcons.error_icon,
              color: nudgeTextColor,
              size: Constants.kSize18,
            ),
            Padding(
              padding: const EdgeInsets.only(left: Constants.kSize8),
              child: Text(
                nudgeText,
                style: AppFonts.georamaMedium12.copyWith(color: nudgeTextColor),
              ),
            )
          ],
        ),
      ), // Your content goes here
    );
  }
}
