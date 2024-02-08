import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";

class CalendarEventMarkerWidget extends StatelessWidget {
  Color markerColor;

  CalendarEventMarkerWidget({Key? key, required this.markerColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Container(
          width: Constants.kSize40,
          height: Constants.kSize40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: markerColor.withOpacity(0.3),
          ),
        ), // Assuming one event per date
      ),
    );
    ;
  }
}
