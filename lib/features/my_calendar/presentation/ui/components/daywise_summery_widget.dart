import "package:dls/assets/constants.dart";
import 'package:flutter/material.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:dls/fonts/app_fonts.dart';
class DayWiseSummeryWidget extends StatelessWidget {
  const DayWiseSummeryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Card(
        margin: EdgeInsets.all(16),
        // Define the shape of the card
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
    ),
    // Define how the card's content should be clipped
    clipBehavior: Clip.antiAliasWithSaveLayer,
    // Define the child widget of the card
    child: Container(
      height: 80,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.primaryBackgroundWhite,
        border: Border(
          left: BorderSide(
            color: AppColors.secondaryBlue,
            width: Constants.kSize5, // Adjust the width of the blue line as needed
          ),
        ),
      ),
       child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
       Padding(padding: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("25", style: AppFonts.georamaSemiBold16,),
            Text("Apr"),
          ],
        ),
       ),
        DayCircularItem(label: "PTP", value: "03", isSelected: true),
        DayCircularItem(label: "PTP", value: "03",isSelected: false),
        DayCircularItem(label: "PTP", value: "03",isSelected: false),
        DayCircularItem(label: "PTP", value: "03",isSelected: true),
      ],
    )
    )
    );
  }
}

class DayCircularItem extends StatelessWidget {
  String label;
  String value;
  bool isSelected;

  DayCircularItem({super.key, required this.label,required this.value, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: EdgeInsets.all(6),
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
              color: isSelected ? AppColors.primaryDarkGrey : AppColors.primaryBackgroundWhite,
              borderRadius: BorderRadius.circular(Constants.kPadding110),
              border: Border.all(width: Constants.kSize1, color: AppColors.primaryGrey)),
          child: Text(value, style: TextStyle(color: isSelected? AppColors.primaryWhite : AppColors.primaryBlack)),
        ),
        Center(
          child: Text(label)
        )
      ],

    );
  }
}

