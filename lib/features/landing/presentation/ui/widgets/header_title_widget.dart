import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import 'package:flutter/material.dart';

class HeaderTitleWidget extends StatefulWidget {
  const HeaderTitleWidget({super.key});

  @override
  State<HeaderTitleWidget> createState() => _HeaderTitleWidgetState();
}

class _HeaderTitleWidgetState extends State<HeaderTitleWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.add_chart_outlined,
          size: 14,
        ),
        const SizedBox(width: 8.0),
        Expanded(
          child: Text(
            'My tasks',
            style: TextStyle(fontSize: Constants.kSize14, fontWeight: FontWeight.bold, color: AppColors.primaryDarkGrey),
          ),
        ),
        // const ImageIcon(
        //   AssetImage(AppAssetImageName.rightArrowGray),
        //   size: 14,
        // ),
      ],
    );
  }
}
