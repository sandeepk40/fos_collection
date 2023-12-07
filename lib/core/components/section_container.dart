import "package:flutter/material.dart";

class SectionContainer extends StatelessWidget {
  const SectionContainer({
    required this.childWidget,
    this.navigatorKey,
  });

  final Widget childWidget;
  final GlobalKey<NavigatorState>? navigatorKey;
  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => childWidget,
        );
      },
    );
  }
}
