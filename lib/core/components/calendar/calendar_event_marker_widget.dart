import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class CalendarEventMarkerWidget extends StatelessWidget {
  final Color markerColor;
  final DateTime eventDate;

  CalendarEventMarkerWidget(
      {Key? key, required this.markerColor, required this.eventDate})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Constants.kSize40,
      height: Constants.kSize40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: markerColor,
      ),
      child: Center(
        child: Text(
          eventDate.day.toString(),
          style: AppFonts.georamaRegular12,
        ),
      ),
    );
  }
}
