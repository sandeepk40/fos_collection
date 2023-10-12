import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_colors.dart';

TextStyle textStyleSearch(Color color, double fontSize) {
  return _baseTextStyle(fSize: fontSize, textColor: color);
}

TextStyle textStyleRegular(Color color, double fontSize) {
  return _baseTextStyle(
      fSize: fontSize, fWeight: FontWeight.w500, textColor: color);
}

TextStyle textStyleRegularW500(Color color, double fontSize) {
  return _baseTextStyle(
      fSize: fontSize, fWeight: FontWeight.w500, textColor: color);
}

TextStyle textStyleRegularW400(Color color, double fontSize) {
  return _baseTextStyle(
      fSize: fontSize, fWeight: FontWeight.w400, textColor: color);
}

TextStyle textStyleRegularW600(Color color, double fontSize) {
  return _baseTextStyle(
      fSize: fontSize, fWeight: FontWeight.w600, textColor: color);
}

TextStyle textStyleRegularW700(Color color, double fontSize) {
  return _baseTextStyle(
      fSize: fontSize, fWeight: FontWeight.w700, textColor: color);
}

TextStyle textStyleRegularW800(Color color, double fontSize) {
  return _baseTextStyle(
      fSize: fontSize, fWeight: FontWeight.w800, textColor: color);
}

TextStyle _baseTextStyle(
    {Color textColor = const Color(textColorPrimary),
    FontWeight fWeight = FontWeight.w400,
    double fSize = 12}) {
  return TextStyle(
    color: textColor,
    fontSize: fSize,
    fontFamily: 'Georama',
    fontWeight: fWeight,
  );
}

TextStyle regularTextStyle(
    {Color textColor = const Color(textColorPrimary),
    FontWeight fWeight = FontWeight.w400,
    double fSize = 14.00}) {
  return _baseTextStyle();
}

TextStyle semiBoldTextStyle(
    {Color textColor = const Color(textColorPrimary),
    FontWeight fWeight = FontWeight.w600,
    double fSize = 14.00}) {
  return _baseTextStyle(fSize: fSize, textColor: textColor, fWeight: fWeight);
}

TextStyle captionBoldTextStyle(
    {Color textColor = const Color(textColorPrimary)}) {
  return _baseTextStyle(fWeight: FontWeight.w700, textColor: textColor);
}

TextStyle captionTextStyle({Color textColor = const Color(textColorPrimary)}) {
  return _baseTextStyle(textColor: textColor);
}

TextStyle titleTextStyle(
    {Color textColor = const Color(textColorPrimary), double fSize = 14}) {
  return _baseTextStyle(
      fSize: fSize, fWeight: FontWeight.w600, textColor: textColor);
}

TextStyle calendarTabUnselectedStyle({FontWeight fWeight = FontWeight.w400}) {
  return TextStyle(
    color: Color(unselectedTabTextColor),
    fontSize: 13,
    fontFamily: 'EYInterstate',
    fontWeight: fWeight,
  );
}

TextStyle calendarTabSelectedStyle() {
  return calendarTabUnselectedStyle(fWeight: FontWeight.w700);
}
