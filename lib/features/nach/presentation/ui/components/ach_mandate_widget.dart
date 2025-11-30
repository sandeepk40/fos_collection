import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";

import "../../../nach_constants.dart";

class ACHMandateWidget extends StatelessWidget {
  final String achName;
  final String selectedAchValue;
  final Function(String value)? onNachSelectedValue;
  final bool isValidACH;
  ACHMandateWidget(
      {super.key,
      required this.achName,
      required this.selectedAchValue,
      required this.onNachSelectedValue,
      required this.isValidACH});
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: Constants.kSize8),
        child: Row(
          children: [
            RadioGroup<String>(
              groupValue: selectedAchValue,
              onChanged: (value) {
                onNachSelectedValue!(value ?? "");
              },
              child: Radio<String>(
                fillColor: WidgetStateColor.resolveWith((states) => (achName ==
                                NACHConstants.kUpi &&
                            isValidACH) ||
                        (achName == NACHConstants.kScanNach)
                    ? AppColors.primaryDisabledGrey
                    : selectedAchValue.isNotEmpty && achName == selectedAchValue
                        ? AppColors.secondaryBlue
                        : AppColors.primaryGrey),
                value: achName,
              ),
            ),
            Text(
              achName,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  color: (achName == NACHConstants.kUpi && isValidACH) ||
                          (achName == NACHConstants.kScanNach)
                      ? AppColors.primaryDisabledGrey
                      : AppColors.primaryBlack),
            ),
          ],
        ));
  }
}
