import 'package:flutter/material.dart';
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/collection_dashboard_screen.dart";
import "package:mocktail/mocktail.dart";

class FakeRoute extends Fake implements Route {}
class MockNavigatorObserver extends Mock implements NavigatorObserver {}
class MockNavigatorObserver1 extends Mock implements NavigatorObserver {
  @override
  void didPush(dynamic route, dynamic previousRoute) { }
  @override
  void didPop(dynamic route, dynamic previousRoute) { }
}

class TestableWidgetWrapper extends StatelessWidget {
  const TestableWidgetWrapper(
      {Key? key, required this.childWidget, this.mockObserver})
      : super(key: key);
  final Widget childWidget;
  final NavigatorObserver? mockObserver;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:childWidget
    );
  }
}
