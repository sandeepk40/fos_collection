import 'package:flutter/material.dart';

class FCCard extends StatelessWidget {
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Widget child;

  const FCCard({
    super.key,
    required this.child,
    this.margin = const EdgeInsets.all(8.0),
    this.padding,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color, // Color.fromRGB(249,210,216,255)
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 10.0,
          ),
        ],
      ),
      margin: margin,
      padding: padding,
      child: child,
    );
  }
}