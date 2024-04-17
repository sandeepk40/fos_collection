import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";

class LinkedLoanHeaderWidget extends StatelessWidget {
  final String headerTitle;
  final String headerSubTitle;
  final Function() onCallClick;
  final Function() onLocationClick;
  const LinkedLoanHeaderWidget({
    super.key,
    required this.headerTitle,
    required this.headerSubTitle,
    required this.onCallClick,
    required this.onLocationClick,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _getHeaderDecoration(context),
      padding: EdgeInsets.symmetric(
          horizontal: Constants.kSize20, vertical: Constants.kSize28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  headerTitle,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        color: context.getColor(AppColor.primary_white),
                      ),
                ),
                const SizedBox(
                  height: Constants.kSize8,
                ),
                Padding(
                  padding: EdgeInsets.only(top: Constants.kSize3),
                  child: Text(
                    headerSubTitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: context.getColor(AppColor.primary_white),
                        ),
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              InkWell(
                key: ValueKey("LinkedDetails_Call_Action"),
                onTap: onCallClick,
                child: Column(
                  children: <Widget>[
                    Icon(
                      Icons.call_outlined,
                      color: AppColors.primaryWhite,
                      size: Constants.kSize24,
                    ),
                    const SizedBox(
                      height: Constants.kSize4,
                    ),
                    Text(
                      context.allocatedAccountLocalization.callText,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: context.getColor(AppColor.primary_white)),
                    ), // <-- Text
                  ],
                ),
              )
            ],
          ),
          SizedBox(width: Constants.kSize20),
          Column(
            children: [
              InkWell(
                key: ValueKey("LinkedDetails_Location_Action"),
                onTap: onLocationClick,
                child: Column(
                  children: <Widget>[
                    Icon(
                      Icons.location_on_outlined,
                      color: AppColors.primaryWhite,
                      size: Constants.kSize24,
                    ),
                    const SizedBox(
                      height: Constants.kSize4,
                    ),
                    Text(
                      context.allocatedAccountLocalization.locationText,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: context.getColor(AppColor.primary_white)),
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _getHeaderDecoration(BuildContext context) {
    return BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
          context.getColor(AppColor.primary_shadow_black),
          context.getColor(AppColor.primary_dark_grey),
        ]));
  }
}
