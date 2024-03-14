import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";

class ACHMandateWidget extends StatelessWidget {
  final String achName;
  final String selectedAchValue;
  final Function(String value)? selectACHValue;
  ACHMandateWidget(
      {super.key,
      required this.achName,
      required this.selectedAchValue,
      required this.selectACHValue});
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: Constants.kSize8),
        child: Row(
          children: [
            Radio<String>(
              fillColor: MaterialStateColor.resolveWith((states) =>
                  selectedAchValue.isNotEmpty && achName == selectedAchValue
                      ? AppColors.secondaryBlue
                      : AppColors.primaryGrey),
              value: achName,
              groupValue: selectedAchValue,
              onChanged: (value) {
                selectACHValue!(value ?? "");
              },
            ),
            Text(
              achName,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w400, color: AppColors.primaryBlack),
            ),
          ],
        ));
  }
}
