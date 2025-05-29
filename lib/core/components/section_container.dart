import "package:dynatrace_flutter_plugin/dynatrace_flutter_plugin.dart";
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
      observers: [DynatraceNavigationObserver()],
      key: navigatorKey,
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => childWidget,
        );
      },
    );
  }
}
