import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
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
        const SizedBox(width: Constants.kPadding8),
        Text(
          context.collectionCommonLocalization.quickUtilitiesText,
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
  QuickUtilitiesDetails({super.key, required this.onPressedTile, this.isOnline=true});

  final Function onPressedTile;
  bool isOnline;
  List<QuickUtilitiesModel> list = [];

  @override
  Widget build(BuildContext context) {
    _getQuickUtilitiesList(context);
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: Constants.kPadding10, vertical: Constants.kPadding10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(Constants.kSize10),
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: Constants.kSize1,
          ),
        ],
      ),
      child: SizedBox(
        height: Constants.kSize100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: list.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                (index == 1 && !isOnline) ? null : onPressedTile(index);
              },
              child: SizedBox(
                width: Constants.kSize100,
                child: ImageTextWithColumnWidget(
                  isOnline : isOnline,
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

  void _getQuickUtilitiesList(BuildContext context) {
    if (list.isEmpty) {
      list = [
        QuickUtilitiesModel(
            title: context.collectionCommonLocalization.myListOfAccountsText,
            imageName: kAccountList),
        QuickUtilitiesModel(
            title: context.collectionCommonLocalization.rollRate,
            imageName: kRollRate),
        QuickUtilitiesModel(
          title: context.collectionCommonLocalization.myCalender,
          imageName: "calender",
        ),
        QuickUtilitiesModel(
          title: context.collectionCommonLocalization.myCalender,
          imageName: "calender",
        ),
      ];
    }
  }
}

class ImageTextWithColumnWidget extends StatelessWidget {
  const ImageTextWithColumnWidget(
      {super.key,
      this.imageWidth = 44.0,
      this.imageHeight = 44.0,
      this.isOnline = false,
      required this.imageName,
      required this.title,
      this.badgeCount});

  final double imageWidth, imageHeight;
  final String imageName;
  final String title;
  final bool isOnline;
  final String? badgeCount;

  @override
  Widget build(BuildContext context) {
    var icon;
    switch (imageName) {
      case kAccountList:
        {
          icon = Icon(
              color: AppColors.primaryDarkBlack, FOSIcons.outline_view_list);
          break;
        }
      case kRollRate:
        {
          icon = Icon(color: isOnline ? AppColors.primaryDarkBlack : AppColors.primaryDisabledGrey , FOSIcons.roll_rate);
          break;
        }
      case kCalender:
        {
          icon = Icon(color: AppColors.primaryDarkBlack, FOSIcons.calendar);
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
