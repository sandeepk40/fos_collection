import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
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

class QuickUtilitiesDetails extends StatefulWidget {
  final bool isSuperVisor;

  QuickUtilitiesDetails(
      {super.key,
      required this.onPressedTile,
      this.isOnline = true,
      bool? isSuperVisor})
      : isSuperVisor = isSuperVisor ?? false;

  final Function(QuickUtilMenu menu) onPressedTile;
  bool isOnline;

  @override
  State<QuickUtilitiesDetails> createState() => _QuickUtilitiesDetailsState();
}

class _QuickUtilitiesDetailsState extends State<QuickUtilitiesDetails> {
  List<QuickUtilitiesModel> menuList = [
    QuickUtilitiesModel(
      menu: QuickUtilMenu.account,
    ),
    QuickUtilitiesModel(
      menu: QuickUtilMenu.rollRate,
    ),
    QuickUtilitiesModel(
      menu: QuickUtilMenu.calendar,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _validateMenu();
  }

  @override
  Widget build(BuildContext context) {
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
          itemCount: menuList.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                (menuList[index].menu == QuickUtilMenu.rollRate &&
                        !widget.isOnline)
                    ? null
                    : widget.onPressedTile(menuList[index].menu);
              },
              child: SizedBox(
                width: Constants.kSize100,
                child: ImageTextWithColumnWidget(
                  isOnline: widget.isOnline,
                  menu: menuList[index].menu,
                  badgeCount: menuList[index].badgeCount,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _validateMenu() {
    if (widget.isSuperVisor) {
      menuList.insert(0, QuickUtilitiesModel(menu: QuickUtilMenu.feTracking));
      menuList.removeWhere((element) => element.menu == QuickUtilMenu.rollRate);
    }
  }

 /* void _getQuickUtilitiesList(BuildContext context) {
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
  }*/
}

class ImageTextWithColumnWidget extends StatelessWidget {
  const ImageTextWithColumnWidget(
      {super.key,
      this.imageWidth = 44.0,
      this.imageHeight = 44.0,
      this.isOnline = false,
      required this.menu,
      this.badgeCount});

  final double imageWidth, imageHeight;
  final bool isOnline;
  final String? badgeCount;
  final QuickUtilMenu menu;

  @override
  Widget build(BuildContext context) {
    var container = Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
          shape: BoxShape.circle, color: AppColors.primaryLightGrey1),
      child: _loadIcon(menu),
    );
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          width: imageWidth,
          height: imageHeight,
          child: (badgeCount ?? "").isNotEmpty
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
          _loadTitle(context, menu),
          style: TextStyle(
              fontSize: Constants.kSize10, color: AppColors.primaryDarkGrey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  String _loadTitle(BuildContext context, QuickUtilMenu menu) {
    switch (menu) {
      case QuickUtilMenu.feTracking:
        return context.collectionCommonLocalization.feTracking;
      case QuickUtilMenu.account:
        return context.collectionCommonLocalization.myListOfAccountsText;
      case QuickUtilMenu.rollRate:
        return context.collectionCommonLocalization.rollRate;
      case QuickUtilMenu.calendar:
        return context.collectionCommonLocalization.myCalender;
    }
  }

  Icon _loadIcon(QuickUtilMenu menu) {
    switch (menu) {
      case QuickUtilMenu.feTracking:
        return Icon(
            color: isOnline
                ? AppColors.primaryDarkBlack
                : AppColors.primaryDisabledGrey,
            FOSIcons.ep_location);
      case QuickUtilMenu.account:
        return Icon(
            color: AppColors.primaryDarkBlack, FOSIcons.outline_view_list);
      case QuickUtilMenu.rollRate:
        return Icon(
            color: isOnline
                ? AppColors.primaryDarkBlack
                : AppColors.primaryDisabledGrey,
            FOSIcons.ep_location);
      case QuickUtilMenu.calendar:
        return Icon(color: AppColors.primaryDarkBlack, FOSIcons.calendar);
    }
  }
}
