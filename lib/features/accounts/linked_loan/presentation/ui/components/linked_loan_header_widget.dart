import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/constants/app_strings.dart";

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
      decoration:_getHeaderDecoration(),
      padding: EdgeInsets.all(Constants.kSize18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                headerTitle,
                style: TextStyle(
                  fontSize: Constants.kSize20,
                  color: AppColors.primaryWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: Constants.kSize8,
              ),
              Padding(
                padding: EdgeInsets.only(top: Constants.kSize3),
                child: Text(
                  headerSubTitle,
                  style: TextStyle(
                    fontSize: Constants.kSize16,
                    color: AppColors.primaryWhite,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ],
          ),
          Column(
            children: [
              InkWell(
                key: ValueKey("LinkedDetails_Call_Action"),
                onTap: () {},
                child: Column(
                  children: <Widget>[
                    Icon(
                      FOSIcons.phone_icon,
                      color: AppColors.primaryWhite,
                      size: Constants.kSize24,
                    ),
                    const SizedBox(
                      height: Constants.kSize8,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(Constants.kSize3),
                      child: Text(
                        kCall,
                        style: TextStyle(
                          fontSize: Constants.kSize16,
                          color: AppColors.primaryWhite,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ), // <-- Text
                  ],
                ),
              )
            ],
          ),
          Column(
            children: [
              InkWell(
                key: ValueKey("LinkedDetails_Location_Action"),
                onTap: () {},
                child: Column(
                  children: <Widget>[
                    Icon(
                      FOSIcons.ep_location,
                      color: AppColors.primaryWhite,
                      size: Constants.kSize24,
                    ),
                    const SizedBox(
                      height: Constants.kSize8,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(Constants.kSize3),
                      child: Text(
                        kLocation,
                        style: TextStyle(
                          fontSize: Constants.kSize16,
                          color: AppColors.primaryWhite,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ), // <-- Text
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _getHeaderDecoration() {
    return  BoxDecoration(
        gradient:
        LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kLinkedLoanHeaderGradientColor1,kLinkedLoanHeaderGradientColor2]));
  }
}
