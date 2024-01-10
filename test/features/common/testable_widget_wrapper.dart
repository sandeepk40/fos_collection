import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:fos_collection/l10n/allocated_accounts_localizations.dart";
import "package:fos_collection/l10n/collection_common_localizations.dart";
import "package:fos_collection/l10n/disposition_deposition_localizations.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:mocktail/mocktail.dart";

class FakeRoute extends Fake implements Route {}

final recordPtpScreen = MaterialPageRoute(builder: (_) => Scaffold());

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
      home:childWidget,
      supportedLocales: [
        Locale("en", "US"),
      ],
      localizationsDelegates: [
        //Collection Module Localization
        AllocatedAccountLocalizations.delegate,
        CollectionCommonLocalizations.delegate,
        DispositionAndDepositionLocalizations.delegate
      ],

    );
  }
}

WidgetWrapper collectionMaterialWidgetWrapper() {
  return materialAppWrapper(
    theme: AppTheme.lightTheme,
    localizations: [
      AllocatedAccountLocalizations.delegate,
      CollectionCommonLocalizations.delegate,
      DispositionAndDepositionLocalizations.delegate,
    ],
  );
}