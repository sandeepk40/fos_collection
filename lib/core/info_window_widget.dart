import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class InfoWindowWidget extends StatelessWidget {
  final Widget titleWidget;
  final double arrowPosition;

  InfoWindowWidget({required this.titleWidget, required this.arrowPosition});

  @override
  Widget build(BuildContext context) {
    return Stack(
      key: ValueKey("info_widget_key"),
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: Constants.kSize10, vertical: Constants.kSize10),
          margin: EdgeInsets.only(bottom: Constants.kSize20),
          decoration: BoxDecoration(
            color: context.getColor(AppColor.primary_white),
            borderRadius: BorderRadius.circular(Constants.kSize4),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.8),
                spreadRadius: Constants.kSize2,
                blurRadius: Constants.kSize8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: titleWidget,
        ),
        Positioned(
          left: arrowPosition,
          bottom: 0,
          child: CustomPaint(
            size: Size(Constants.kSize30, Constants.kSize28),
            painter: ArrowPainter(),
          ),
        ),
      ],
    );
  }
}

class ArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = Colors.white;
    Path path = Path();
    path.lineTo(20, 0);
    path.lineTo(10, 20);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
