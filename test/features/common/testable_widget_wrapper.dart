import 'package:flutter/material.dart';

class TestableWidgetWrapper extends StatelessWidget {
  const TestableWidgetWrapper({Key? key, required this.childWidget})
      : super(key: key);
  final Widget childWidget;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:childWidget
    );
  }
}
