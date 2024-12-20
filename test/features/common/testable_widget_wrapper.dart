import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:dls/theme/app_theme.dart";
import "package:fos_collection/l10n/allocated_accounts_localizations.dart";
import "package:fos_collection/l10n/collection_common_localizations.dart";
import "package:fos_collection/l10n/disposition_deposition_localizations.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:mocktail/mocktail.dart";

class FakeRoute extends Fake implements Route {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

// "Fake" routes used to verify the right route was pushed
final raiseATicketScreen = MaterialPageRoute(builder: (_) => Container());
final ticketDetailScreen = MaterialPageRoute(builder: (_) => Container());
final viewPayInSlipScreen = MaterialPageRoute(builder: (_) => Container());
final pisDetailScreen = MaterialPageRoute(builder: (_) => Container());
final bankBranchDepositionScreen =
    MaterialPageRoute(builder: (_) => Container());
final recordPtpScreen = MaterialPageRoute(builder: (_) => Container());
final accountDetailsScreen = MaterialPageRoute(builder: (_) => Container());
final viewSOAScreenNavigator = MaterialPageRoute(builder: (_) => Container());
final sendPaymentLinkNavigator = MaterialPageRoute(builder: (_) => Container());
final collectPaymentNavigator = MaterialPageRoute(builder: (_) => Container());
final onReportErrorScreen = MaterialPageRoute(builder: (_) => Container());
final onRemoveErrReceiptScreen = MaterialPageRoute(builder: (_) => Container());
final onCancelPisScreen = MaterialPageRoute(builder: (_) => Container());
final depositionScreen = MaterialPageRoute(builder: (_) => Container());
final onTapAttachment = MaterialPageRoute(builder: (_) => Container());

class TestableWidgetWrapper extends StatelessWidget {
  TestableWidgetWrapper(
      {Key? key, required this.childWidget, this.mockObserver})
      : super(key: key);
  final Widget childWidget;
  final NavigatorObserver? mockObserver;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: childWidget,
      navigatorObservers: mockObserver != null ? [mockObserver!] : [],
      navigatorKey: collectionGlobalNavigatorKey,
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

class TestableWidgetWrapperWithoutNavigator extends StatelessWidget {
  TestableWidgetWrapperWithoutNavigator({Key? key, required this.childWidget})
      : super(key: key);
  final Widget childWidget;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: childWidget,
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
