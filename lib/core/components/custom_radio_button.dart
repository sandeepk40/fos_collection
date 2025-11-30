import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

//TODO - WHY do we need it as stateful widget
class CustomRadioButton extends StatefulWidget {
  final String? label;
  final String? actualValue;
  final String? group;
  final double? fontSize;
  final Color? radioColor;
  final Color? textColor;
  final VoidCallback? onPressed;
  final bool? isSubtitleVisible;
  final bool showMainContract;
  final bool? isMainContact;
  final Widget? subTitleWidget;
  final String? captionText;

  const CustomRadioButton(
      {Key? key,
      this.label,
      this.actualValue,
      this.fontSize,
      this.group,
      this.onPressed,
      this.radioColor,
      this.textColor,
      this.isSubtitleVisible = false,
      this.showMainContract = false,
      this.isMainContact,
      this.subTitleWidget,
      this.captionText})
      : super(key: key);

  @override
  State<CustomRadioButton> createState() => CustomRadioButtonState();
}

class CustomRadioButtonState extends State<CustomRadioButton> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label!,
            style: TextStyle(
                color: widget.textColor,
                fontWeight: FontWeight.w600,
                fontSize: widget.fontSize!),
          ),
          if (widget.captionText != null) ...[
            SizedBox(
              height: Constants.kSize10,
            ),
            Text(
              widget.captionText!,
              style: TextStyle(
                  color: widget.textColor,
                  fontWeight: FontWeight.w400,
                  fontSize: Constants.kSize12),
            ),
          ]
        ],
      ),
      subtitle: Visibility(
        visible: widget.isSubtitleVisible ?? false,
        child: widget.subTitleWidget ?? IgnorePointer(),
      ),
      leading: RadioGroup<String>(
        groupValue: widget.group!,
        onChanged: (value) {
          if (widget.onPressed != null) {
            widget.onPressed!();
          }
        },
        child: Radio<String>(
          fillColor:
              WidgetStateColor.resolveWith((states) => widget.radioColor!),
          value: widget.actualValue!,
        ),
      ),
      trailing: Visibility(
        visible: widget.showMainContract,
        child: (widget.isMainContact ?? false)
            ? Icon(
                FOSIcons.link,
                color: context.getColor(AppColor.primary_shadow_black),
                size: Constants.kSize24,
              )
            : IgnorePointer(),
      ),
    );
  }
}
