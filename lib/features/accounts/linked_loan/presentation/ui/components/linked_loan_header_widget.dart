import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";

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
        margin: EdgeInsets.only(top: Constants.kPadding32),
        color: AppColors.primaryBlack,
        child: Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding16,
              top: Constants.kPadding24,
              bottom: Constants.kPadding12),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Loreum Ipsum Pvt ltd",
                    style: TextStyle(
                      fontSize: Constants.kSize24,
                      color: AppColors.primaryWhite,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: Constants.kPadding1, left: Constants.kPadding4),
                    child: Text(
                      "Total # of Accounts:15",
                      style: TextStyle(
                        fontSize: Constants.kSize20,
                        color: AppColors.primaryWhite,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    key: ValueKey("LinkedDetails_Call_Action"),
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(
                          FOSIcons.phone_icon,
                          color: AppColors.primaryWhite,
                          size: Constants.kSize16,
                        ),
                        const SizedBox(
                          height: Constants.kSize8,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(Constants.kSize8),
                          child: Text(
                            kCall,
                            style: Theme.of(context).textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                        ), // <-- Text
                      ],
                    ),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    key: ValueKey("LinkedDetails_Location_Action"),
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(
                          FOSIcons.ep_location,
                          color: AppColors.primaryWhite,
                          size: Constants.kSize16,
                        ),
                        const SizedBox(
                          height: Constants.kSize8,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(Constants.kSize8),
                          child: Text(
                            kLocation,
                            style: Theme.of(context).textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                        ), // <-- Text
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ));
  }
}
