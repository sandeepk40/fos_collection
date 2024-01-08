import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import 'package:flutter/material.dart';
import "package:fos_collection/core/constants/app_strings.dart";

import "../../../data/models/quick_utilities_model.dart";

class QuickUtilitiesHeader extends StatelessWidget {
  const QuickUtilitiesHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(color: AppColors.primaryDarkBlack, FOSIcons.formkit_tools),
        const SizedBox(width: 8),
        Text(
          kQuickUtilities,
          style: TextStyle(
              fontSize: Constants.kSize14,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGrey),
          textAlign: TextAlign.left,
        ),
      ],
    );
  }
}

class QuickUtilitiesDetails extends StatelessWidget {
  QuickUtilitiesDetails({super.key, required this.onPressedTile});
  final Function onPressedTile;
  final List<QuickUtilitiesModel> list = [
    QuickUtilitiesModel(title: kMyListOfAccounts, imageName: "note"),
    /*QuickUtilitiesModel(
        title: kFeTracking, imageName: "location"),
    QuickUtilitiesModel(
        title: kMyCalendar, imageName: "calender", badgeCount: "5"),*/
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 1.0,
          ),
        ],
      ),
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: list.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                onPressedTile(index);
              },
              child: SizedBox(
                width: 100,
                child: ImageTextWithColumnWidget(
                  imageName: list[index].imageName,
                  title: list[index].title,
                  badgeCount: list[index].badgeCount,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ImageTextWithColumnWidget extends StatelessWidget {
  const ImageTextWithColumnWidget(
      {super.key,
      this.imageWidth = 44.0,
      this.imageHeight = 44.0,
      required this.imageName,
      required this.title,
      this.badgeCount});
  final double imageWidth, imageHeight;
  final String imageName;
  final String title;
  final String? badgeCount;

  @override
  Widget build(BuildContext context) {
    var icon;
    switch (imageName) {
      case "location":
        {
          icon = Icon(color: AppColors.primaryDarkBlack, Icons.location_on);
          break;
        }
      case "note":
        {
          icon = Icon(color: AppColors.primaryDarkBlack, Icons.list_alt);
          break;
        }
      case "calender":
        {
          icon = Icon(color: AppColors.primaryDarkBlack, Icons.calendar_month);
          break;
        }
    }
    var container = Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
          shape: BoxShape.circle, color: AppColors.primaryLightGrey1),
      child: icon,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          width: imageWidth,
          height: imageHeight,
          child: (badgeCount ?? '').isNotEmpty
              ? Badge(
                  label: Text(badgeCount!),
                  child: container,
                )
              : container,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          title,
          style: TextStyle(
              fontSize: Constants.kSize10, color: AppColors.primaryDarkGrey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
