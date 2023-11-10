import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class CCReferredTagWidget extends StatelessWidget {
  final String text;
  final AppColor? statusFillColor;
  final bool isLeftClip;

  const CCReferredTagWidget(
      {Key? key,
        required this.text,
        this.statusFillColor,
        this.isLeftClip = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CCReferredTagClipper(isLeftClip: isLeftClip),
      child: Container(
        color:
        context.getColor(statusFillColor ?? AppColor.secondary_light_blue1),
        child: Padding(
          padding: EdgeInsets.only(
            left: isLeftClip ? Constants.kPadding16 : Constants.kPadding10,
            top: Constants.kPadding4,
            right: isLeftClip ? Constants.kPadding10 : Constants.kPadding16,
            bottom: Constants.kPadding4,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              text,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: context.getColor(statusFillColor != null
                      ? AppColor.primary_white
                      : AppColor.primary_dark_grey)),
            ),
          ),
        ),
      ),
    );
  }
}

class CCReferredTagClipper extends CustomClipper<Path> {
  final bool isLeftClip;
  CCReferredTagClipper({this.isLeftClip = false});
  @override
  Path getClip(Size size) {
    Path path = Path();
    if (isLeftClip) {
      path.lineTo(size.width * 0.143, size.height);
      path.lineTo(0, size.height);
      path.lineTo(size.width * 0.143, size.height * 0.5);
      path.lineTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(size.width * 0.143, size.height);
      path.close();
    } else {
      path.lineTo(size.width - 11, size.height);
      path.lineTo(size.width, size.height);
      path.lineTo(size.width - 11, size.height * 0.5);
      path.lineTo(size.width, 0);
      path.lineTo(0, 0);
      path.lineTo(0, size.height);
      path.lineTo(size.width - 11, size.height);
      path.close();
    }
    return path;
  }

  @override
  bool shouldReclip(CCReferredTagClipper oldClipper) => false;
}
