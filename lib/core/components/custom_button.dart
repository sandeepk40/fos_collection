import "package:flutter/material.dart";

//TODO - Sameer WHY DO we need this as Stateful widget
class CustomButton extends StatefulWidget {
  final String? label;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Widget? icon;
  final Color? borderColor;
  final VoidCallback? onPressed;

  final Color? backgroundColor;
  final TextStyle? style;
  final OutlinedBorder? shape;
  const CustomButton(
      {Key? key,
        this.label,
        this.prefixIcon,
        this.suffixIcon,
        this.borderColor,
        this.icon,
        this.onPressed,
        this.backgroundColor,
        this.style,
        this.shape})
      : super(key: key);

  @override
  State<CustomButton> createState() => CustomButtonState();
}

class CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: widget.backgroundColor == null
                ? Colors.transparent
                : widget.backgroundColor!,
            side: BorderSide(
                color: widget.borderColor == null
                    ? Colors.transparent
                    : widget.borderColor!,
                width: 1),

            shape: widget.shape != null
                ? widget.shape!
                : widget.icon != null
                ? const CircleBorder()
                : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ) // and this
        ),
        onPressed: widget.onPressed!,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[widget.icon!],
            if (widget.prefixIcon != null) ...[widget.prefixIcon!],
            if (widget.label != null) ...[
              Text(widget.label!, style: widget.style ),
            ],
            if (widget.suffixIcon != null) ...[widget.suffixIcon!],
          ],
        ));
  }
}
