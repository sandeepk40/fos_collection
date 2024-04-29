import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class TicketDetailInfoWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  const TicketDetailInfoWidget(
      {super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: AppFonts.georamaSemiBold16
                .copyWith(fontSize: Constants.kPadding16)),
        SizedBox(
          height: Constants.kSize8,
        ),
        Text(subTitle,
            style: AppFonts.georamaRegular14
                .copyWith(fontSize: Constants.kPadding14)),
        SizedBox(
          height: Constants.kSize20,
        ),
      ],
    );
  }
}
