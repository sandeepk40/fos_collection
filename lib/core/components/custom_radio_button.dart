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
  final Widget? subTitleWidget;

  const CustomRadioButton({
    Key? key,
    this.label,
    this.actualValue,
    this.fontSize,
    this.group,
    this.onPressed,
    this.radioColor,
    this.textColor,
    this.isSubtitleVisible = false,
    this.subTitleWidget
  }) : super(key: key);

  @override
  State<CustomRadioButton> createState() => CustomRadioButtonState();
}

class CustomRadioButtonState extends State<CustomRadioButton> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
        title: Text(
          widget.label!,
          style: TextStyle(
              color: widget.textColor,
              fontWeight: FontWeight.w600,
              fontSize: widget.fontSize!),
        ),
        subtitle: Visibility(
          visible: widget.isSubtitleVisible ?? false,
          child: widget.subTitleWidget ?? SizedBox(),
        ),
        leading: Radio<String>(
          fillColor:
              MaterialStateColor.resolveWith((states) => widget.radioColor!),
          value: widget.actualValue!,
          groupValue: widget.group!,
          onChanged: (value) {
            if (widget.onPressed != null) {
              widget.onPressed!();
            }
          },
        ));
  }
}
