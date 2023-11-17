import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import 'package:flutter/material.dart';
import "package:fos_collection/features/landing/data/models/quick_utilities_model.dart";

class QuickUtilitiesHeader extends StatelessWidget {
  const QuickUtilitiesHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.edit_note),
        const SizedBox(width: 8),
        Text(
          "Quick Utilities",
          style: TextStyle(fontSize: Constants.kSize14, fontWeight: FontWeight.bold, color: AppColors.primaryDarkGrey),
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
    QuickUtilitiesModel(
        title: "lisOfAccounts", imageName: ""),
    QuickUtilitiesModel(
        title: "lisOfAccounts", imageName: ""),
    QuickUtilitiesModel(
        title: "lisOfAccounts", imageName: ""),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 10,),
        if ((badgeCount ?? '').isNotEmpty) ...[
          SizedBox(
            width: imageWidth,
            height: imageHeight,
            child: Badge(
              label: Text(badgeCount!),
              child: Icon(Icons.ac_unit_outlined),
            ),
          ),
        ],
        if ((badgeCount ?? '').isEmpty) ...[
          Container(
            width: imageWidth,
            height: imageHeight,
            child: Icon(Icons.calendar_month),
          ),
        ],
        const SizedBox(height: 10,),
        Text(
          title,
          style: TextStyle(fontSize: Constants.kSize10, color: AppColors.primaryDarkGrey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}